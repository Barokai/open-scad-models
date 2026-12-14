#!/usr/bin/env python3
"""Blank the Bambu Lab account ID in Bambu Studio 3MF projects before they are committed.

Bambu Studio writes the signed-in account into <metadata name="DesignerUserId"> of
3D/3dmodel.model. The repo is public, so the files in 3mf/ keep that field empty.
Everything else in the file stays as it is, so Bambu Studio opens it the same way.

Usage:
    python tools/clean_3mf.py 3mf/*.3mf          # clean in place
    python tools/clean_3mf.py --check 3mf/*.3mf  # exit 1 if a file still has an ID
"""
import argparse
import os
import re
import sys
import tempfile
import zipfile

MODEL = "3D/3dmodel.model"
ID_RE = re.compile(rb'(<metadata name="DesignerUserId">)[^<]*(</metadata>)')


def has_id(path):
    with zipfile.ZipFile(path) as z:
        m = ID_RE.search(z.read(MODEL))
        return bool(m and m.group(0) != m.group(1) + m.group(2))


def clean(path):
    fd, tmp = tempfile.mkstemp(suffix=".3mf", dir=os.path.dirname(os.path.abspath(path)))
    os.close(fd)
    try:
        with zipfile.ZipFile(path) as src, zipfile.ZipFile(tmp, "w") as dst:
            for info in src.infolist():
                data = src.read(info)
                if info.filename == MODEL:
                    data = ID_RE.sub(rb"\1\2", data)
                dst.writestr(info, data, compress_type=info.compress_type)
        os.replace(tmp, path)
    finally:
        if os.path.exists(tmp):
            os.remove(tmp)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("files", nargs="+")
    ap.add_argument("--check", action="store_true", help="only report, change nothing")
    a = ap.parse_args()
    dirty = [f for f in a.files if has_id(f)]
    for f in dirty:
        if a.check:
            print(f"{f}: has an account ID")
        else:
            clean(f)
            print(f"{f}: account ID removed")
    if a.check and dirty:
        sys.exit(1)
    if not dirty:
        print("No account IDs found.")


if __name__ == "__main__":
    main()
