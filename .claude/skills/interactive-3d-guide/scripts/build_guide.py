#!/usr/bin/env python3
"""Export the parts of an OpenSCAD model and embed them in an interactive 3D guide page.

The page names its parts in a comment block:

    <!-- guide-parts
    use ../flexispot-pc-holder.scad
    set desk_top=710
    arm_rear      arm(true);
    rubber_arm    arm_rubber(true); arm_rubber(false);
    -->

- `use FILE [as NAME]` is the model, relative to the page. Repeat it to load modules from
  more files. NAME defaults to the file name without `.scad`.
- `set NAME=VALUE` (optional, repeatable) is passed to OpenSCAD as -D NAME=VALUE.
- Every other line is `PART  [NAME:] STATEMENT`: the statement is rendered on its own after
  the `use` lines, so it can call any module of the model with the model's own parameters.
  It must leave the part where it sits in the assembly, not in its print position.
  With `NAME:` only that file is loaded for the part. Without it all files are loaded, and
  the build stops if the statement calls a module or function that more than one of them
  defines, because OpenSCAD would silently take one of them.

    use ../flexispot-subwoofer-cradle.scad as sub
    use ../flexispot-pc-holder.scad as pc
    strap         sub: strap();
    pc_strap      pc: strap();
    hanger        place() hanger_local();

Each part is exported to STL, its vertices are rounded to 1/20 mm and deduplicated, and
the result replaces the line `const PARTS={...};` in the page (the page divides by 20).

Usage:
    python build_guide.py docs/flexispot-pc-holder.html            # rebuild in place
    python build_guide.py docs/x.html --check                      # report, change nothing
    python build_guide.py docs/x.html --keep-stl tmp/              # also keep the STLs

Needs the OpenSCAD CLI: on PATH, in the OPENSCAD variable, or in its default install path.
"""
import argparse
import concurrent.futures
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile

SCALE = 20  # the page stores integer 1/20 mm
SPEC_RE = re.compile(r"<!--\s*guide-parts\b[^\n]*\n(.*?)-->", re.S)
PARTS_RE = re.compile(r"const PARTS=\{[^;]*\};")


def find_openscad():
    for c in (os.environ.get("OPENSCAD"), shutil.which("openscad"),
              r"C:\Program Files\OpenSCAD\openscad.exe",
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.exe",
              "/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD"):
        if c and os.path.isfile(c):
            return c
    sys.exit("OpenSCAD not found: put it on PATH or set OPENSCAD.")


def parse_spec(page_text, page_dir):
    m = SPEC_RE.search(page_text)
    if not m:
        sys.exit("No <!-- guide-parts ... --> block in the page.")
    models, defines, parts = {}, [], []  # models: alias -> path, in `use` order
    for raw in m.group(1).splitlines():
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        key, _, rest = line.partition(" ")
        rest = rest.strip()
        if key == "use":
            u = re.fullmatch(r"(.+?)(?:\s+as\s+([\w-]+))?", rest)
            path = os.path.normpath(os.path.join(page_dir, u.group(1)))
            alias = u.group(2) or os.path.splitext(os.path.basename(path))[0]
            if alias in models:
                sys.exit(f"Two `use` lines are called {alias}: give one of them `as NAME`.")
            if not os.path.isfile(path):
                sys.exit(f"Model not found: {path}")
            models[alias] = path
        elif key == "set":
            defines.append(rest)
        else:
            pre = re.match(r"([\w-]+):\s*(.*)", rest)
            if pre and pre.group(1) in models:
                parts.append((key, [pre.group(1)], pre.group(2)))
            elif pre:
                sys.exit(f"{key}: unknown file name {pre.group(1)}, expected one of {', '.join(models)}.")
            else:
                parts.append((key, list(models), rest))
    if not models:
        sys.exit("The guide-parts block has no `use` line.")
    if not parts:
        sys.exit("The guide-parts block lists no parts.")
    return models, defines, parts


def definitions(path, seen=None):
    """Names of the modules and functions a file defines, including files it includes."""
    seen = set() if seen is None else seen
    if path in seen:
        return set()
    seen.add(path)
    src = open(path, encoding="utf-8").read()
    src = re.sub(r"/\*.*?\*/|//[^\n]*", "", src, flags=re.S)
    names = set(re.findall(r"\b(?:module|function)\s+([A-Za-z_$][\w$]*)", src))
    for inc in re.findall(r"\binclude\s*<([^>]+)>", src):
        p = os.path.normpath(os.path.join(os.path.dirname(path), inc))
        if os.path.isfile(p):
            names |= definitions(p, seen)
    return names


def check_clashes(models, parts):
    """Stop if a part loads several files and calls a name that more than one defines."""
    defs = {a: definitions(p) for a, p in models.items()}
    errors = []
    for name, aliases, stmt in parts:
        if len(aliases) < 2:
            continue
        for call in sorted(set(re.findall(r"([A-Za-z_$][\w$]*)\s*\(", stmt))):
            where = [a for a in aliases if call in defs[a]]
            if len(where) > 1:
                errors.append(f"{name}: {call}() is defined in {' and '.join(where)}; "
                              f"write `{name}  {where[0]}: {stmt}` or name the other file.")
    if errors:
        sys.exit("Ambiguous calls:\n  " + "\n  ".join(errors))


def read_stl(path):
    """Triangles as a flat list of (x, y, z) tuples, from ASCII or binary STL."""
    data = open(path, "rb").read()
    head = data[:512].lstrip()
    if head.startswith(b"solid") and b"facet" in data[:4096]:
        nums = re.findall(rb"vertex\s+(\S+)\s+(\S+)\s+(\S+)", data)
        return [tuple(float(x) for x in v) for v in nums]
    n = struct.unpack_from("<I", data, 80)[0]
    out = []
    for i in range(n):
        f = struct.unpack_from("<12f", data, 84 + i * 50)
        out += [f[3:6], f[6:9], f[9:12]]
    return out


def encode(verts):
    """Indexed mesh in 1/SCALE mm. OpenSCAD writes the triangles in a different order on
    each run, so they are sorted (each one rotated to start at its smallest vertex, which
    keeps the winding). See same_shape() for the triangulation."""
    q = [tuple(round(c * SCALE) for c in v) for v in verts]
    tris = []
    for i in range(0, len(q), 3):
        t = q[i:i + 3]
        if len(set(t)) < 3:
            continue  # degenerate after rounding
        k = t.index(min(t))
        tris.append(tuple(t[k:] + t[:k]))
    index, order = {}, []
    for v in (v for t in sorted(tris) for v in t):
        order.append(index.setdefault(v, len(index)))
    return {"v": [c for v in index for c in v], "i": order}


def same_shape(a, b):
    """True if two encoded parts have the same vertices, triangle count and volume.
    OpenSCAD can split a flat face into different triangles from one run to the next,
    so an unchanged part is not always encoded the same way."""
    if a is None or len(a["i"]) != len(b["i"]):
        return False
    va = sorted(zip(*[iter(a["v"])] * 3))
    vb = sorted(zip(*[iter(b["v"])] * 3))
    if va != vb:
        return False

    def volume(p):
        v = list(zip(*[iter(p["v"])] * 3))
        s = 0
        for i in range(0, len(p["i"]), 3):
            (x0, y0, z0), (x1, y1, z1), (x2, y2, z2) = (v[k] for k in p["i"][i:i + 3])
            s += x0 * (y1 * z2 - z1 * y2) - y0 * (x1 * z2 - z1 * x2) + z0 * (x1 * y2 - y1 * x2)
        return s

    return volume(a) == volume(b)


def render(openscad, models, defines, name, stmt, workdir):
    """models: the files to load for this part."""
    scad = os.path.join(workdir, name + ".scad")
    stl = os.path.join(workdir, name + ".stl")
    with open(scad, "w", encoding="utf-8") as f:
        for m in models:
            f.write(f"use <{m.replace(os.sep, '/')}>\n")
        f.write(stmt + "\n")
    cmd = [openscad, "-o", stl]
    for d in defines:
        cmd += ["-D", d]
    cmd.append(scad)
    r = subprocess.run(cmd, capture_output=True, text=True)
    log = r.stderr + r.stdout
    if r.returncode or not os.path.isfile(stl) or re.search(r"^(ERROR|WARNING)", log, re.M):
        sys.exit(f"{name}: OpenSCAD failed\n{log}")
    return name, read_stl(stl)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("page")
    ap.add_argument("--check", action="store_true", help="report sizes and whether the page is up to date")
    ap.add_argument("--keep-stl", metavar="DIR", help="keep the exported STL files here")
    a = ap.parse_args()

    page = os.path.abspath(a.page)
    text = open(page, encoding="utf-8").read()
    if len(PARTS_RE.findall(text)) != 1:
        sys.exit("The page needs exactly one line `const PARTS={...};`.")
    models, defines, parts = parse_spec(text, os.path.dirname(page))
    check_clashes(models, parts)
    openscad = find_openscad()

    workdir = a.keep_stl or tempfile.mkdtemp(prefix="guide-")
    os.makedirs(workdir, exist_ok=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=os.cpu_count() or 4) as ex:
        jobs = [ex.submit(render, openscad, [models[a] for a in al], defines, n, s, workdir)
                for n, al, s in parts]
        results = dict(j.result() for j in jobs)
    if not a.keep_stl:
        shutil.rmtree(workdir, ignore_errors=True)

    old = json.loads(PARTS_RE.search(text).group(0)[len("const PARTS="):-1])
    out = {}
    print(f"{'part':<16}{'triangles':>10}   bounding box (mm)")
    for name, _, _ in parts:
        v = results[name]
        new = encode(v)
        same = same_shape(old.get(name), new)
        out[name] = old[name] if same else new  # keep the stored mesh if only the triangulation differs
        box = " ".join(f"{min(p[k] for p in v):.1f}..{max(p[k] for p in v):.1f}" for k in range(3))
        print(f"{name:<16}{len(v) // 3:>10}   {box}{'' if same else '   changed'}")
    line = "const PARTS=" + json.dumps(out, separators=(",", ":")) + ";"
    new = PARTS_RE.sub(lambda _: line, text)
    print(f"PARTS: {len(line) / 1024:.0f} KiB, page: {len(new.encode('utf-8')) / 1024:.0f} KiB")

    if new == text:
        print("The page is up to date.")
    elif a.check:
        print("The page is out of date: run without --check to rebuild it.")
        sys.exit(1)
    else:
        with open(page, "w", encoding="utf-8", newline="\n") as f:
            f.write(new)
        print(f"Updated {a.page}.")


if __name__ == "__main__":
    main()
