---
name: interactive-3d-guide
description: Build or update an interactive 3D assembly guide (docs/*.html) for an OpenSCAD model in this repo, with three.js, the model's real part geometry, assembly steps, camera views and labels. Use when a model gets a new guide, when a model with a guide changes (its PARTS snapshot must be rebuilt), or when README images should be made from a guide's views.
---

# Interactive 3D guides

A guide is one self-contained HTML page in `docs/`, published by GitHub Pages (see `AGENTS.md`). It shows the printed parts in place on the furniture they mount to, steps through the assembly with animation, offers extra camera views (close-ups, see-through, from below, pulled apart, where to measure) and puts labels with leader lines on the parts. Example: `docs/flexispot-pc-holder.html`, live at https://barokai.github.io/open-scad-models/docs/flexispot-pc-holder.html.

How it works:

- The part geometry comes from the model itself. Each part is rendered by the OpenSCAD CLI to STL, rounded to 1/20 mm, and stored as an indexed mesh in one line `const PARTS={...};` in the page. Nothing is loaded at run time except three.js and a web font from a CDN.
- The rest is written by hand in the page: materials, which part belongs to which step, camera positions, labels, captions and the two tables below the stage.
- three.js is pinned to 0.147.0 and loaded as plain scripts (`build/three.min.js` and `examples/js/controls/OrbitControls.js`). Later versions dropped `examples/js`; moving up means switching to ES modules with an import map.
- Units are the model's millimetres and Z is up, so positions can be copied from the `.scad` file. The page sets `cam.up` to Z.

## Files

| File | What it is |
|---|---|
| `template.html` | Starting point for a new guide. The marked blocks at the top of the script are the model-specific part; the engine below them normally needs no change. |
| `scripts/build_guide.py` | Renders the parts listed in the page's `guide-parts` comment and writes them into `const PARTS`. Needs the OpenSCAD CLI. |
| `scripts/shot.py` | Screenshots of any step or view with headless Chrome, and with `--sheet` a side-by-side image for the README (needs Pillow). |

## Making a new guide

1. **Plan the content first.** Steps are the mounting order, one button each (about 3 to 6). Views are what a person checking the part needs to see: a close-up of each joint, a see-through view where something hides a part, from below, pulled apart to show pads or hidden faces, and "where to measure" for PLACEHOLDER values. Captions are instructions in plain sentences.
2. **Get the model ready.** `build_guide.py` puts each statement after `use <model.scad>`, so:
   - Every part needs a module call that leaves it where it sits in the assembly (not in its print position). Add a small wrapper module to the model if needed, such as `module place() { translate(...) children(); }`.
   - Only modules and functions are visible through `use`, not the model's variables. Move expressions into a module or function.
   - STL keeps no colour and drops `%` and `*` objects, so the ghost furniture (desk leg, the device being held) needs modules that draw it without those modifiers.
   - A guide can load several model files, for example the PC holder's desk leg as furniture for the subwoofer hanger. OpenSCAD silently takes one of two modules with the same name, so the script guards against that (see the next step).
3. **Copy `template.html` to `docs/<model>.html`** and fill in the `guide-parts` comment: `use ../<model>.scad`, optional `set name=value` lines (passed as `-D`), then one `part  statement;` line per mesh. Split parts that move or are coloured separately into their own lines.

   With more than one file, give each a short name and prefix a part with the file it comes from. That part is then rendered with only that file loaded. A part without a prefix loads all files, and the build stops if it calls a module or function that more than one of them defines.

   ```
   use ../flexispot-subwoofer-cradle.scad as sub
   use ../flexispot-pc-holder.scad as pc
   strap     sub: strap();
   pc_strap  pc: strap();
   leg       desk_leg();
   ```

   Without `as`, the name is the file name without `.scad`.
4. **Build:** `python .claude/skills/interactive-3d-guide/scripts/build_guide.py docs/<model>.html`. It prints triangles and the bounding box of each part; check them against the model. Keep the page well below 300 KB: if a part is large, render it with fewer facets (a `set` line works when the model takes `$fn` from a top-level variable).
5. **Fill in the script blocks:** `M` materials, `OBJ` (part, group, material), `GROUPS` (in which step a group appears and the offset it slides in from), `STEPS`, `VIEWS` (`s` = which step's end state, `ghost`, `lift`, `below`), `L` labels, and the text and tables in the HTML. Use `extra()` for hand-built objects (screws, straps, a simple box for the device) and `custom()` for animation beyond sliding in, such as revealing a strap along its path with `setDrawRange` as in the PC holder guide.
6. **Look at every step and view** (see Checking) and fix camera positions and label points until each picture shows what its caption says.
7. **Publish:** link the guide from the model's README section with its full Pages URL plus a link to the source, as the PC holder section does. The page goes live after merging to `main`.

### Conventions

- Colours: printed parts orange (`or`, second part `or2`), straps red, rubber teal, felt purple, screws steel, furniture dark grey, the held device near black or ghosted. Label border classes match: `o`, `r`, `t`, `p`, or `''` for neutral.
- Labels: at most about five per view, a few words each. They are placed automatically in a column on the left or right and connected by a line to their 3D point. Point at a visible surface, not inside a part.
- Camera: `cam` is the eye, `at` the target, both in mm. On portrait screens the page moves the camera back on its own (`fit()`). Views with `below: 1` may go under the floor and switch on a light from below.
- The page opens at `#<id>` without animation, which is how links and screenshots pick a view. It follows the system's dark mode and skips the animation for `prefers-reduced-motion`.

## Updating after a model change

1. Run `build_guide.py` on the page. It marks the parts whose shape changed. OpenSCAD writes the triangles in a different order on every run and sometimes splits a flat face differently, so the script sorts the triangles and keeps a part's stored mesh when its vertices and volume are unchanged. An unchanged model therefore gives no diff, and `--check` reports whether a page is up to date.
2. Fix what is hand-written: label points, captions and tables with sizes, hand-built objects in `extra()`, camera targets if parts moved.
3. Screenshot the affected views and look at them.

## Checking

```
python .claude/skills/interactive-3d-guide/scripts/shot.py docs/<model>.html start close-up below --out <scratch folder>
```

Then open the PNGs. Check that each label points at the right thing, nothing important is hidden or cut off, ghosted parts read as ghosts, and the animation ends in the assembled state. Also open the page in a real browser once at a phone width (the layout changes below 600 px) and in dark mode. Headless Chrome renders with SwiftShader, so it needs no GPU but takes a few seconds per shot; the CDN must be reachable.

For a README image, put the relevant views side by side:

```
python .claude/skills/interactive-3d-guide/scripts/shot.py docs/<model>.html pads felt --out <scratch folder> --sheet images/<model>-pads.png --cols 2
```

`--crop` cuts the stage out of the default 1280 × 1000 window; adjust it if you change `--size`.
