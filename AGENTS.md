# AGENTS.md

Guidance for AI agents (and humans) working in this repository. This file is the source of truth; `CLAUDE.md` only imports it.

## What this repo is

Parametric 3D-printable models in [OpenSCAD](https://openscad.org/): one `.scad` file per part or enclosure in the repo root, shared modules in `lib/enclosure-parts.scad`, preview renders in `images/`, interactive 3D guides in `docs/`, Bambu Studio projects in `3mf/`, helper scripts in `tools/`. Public repo, no build system, no dependencies. The only CI is the GitHub Pages build.

## Layout and conventions

- One model per root-level `.scad` file. Key parameters sit at the top and are documented in the file header and in `README.md`.
- Reusable pieces (rounded box, countersunk hole, vent slots, snap ridge) go into `lib/enclosure-parts.scad` and are loaded with `use <lib/enclosure-parts.scad>`. The library renders nothing on its own. Prefer adding to it over copying modules between files.
- Units are millimetres. Coordinates for the wall boxes: X along the wall, Y up, Z out of the wall.
- Models switch their output with a `view` variable (`"print"`, `"assembly"`, single parts such as `"base"`/`"lid"`). `view = "print"` is the default and must stay print-ready: everything printable without supports, base and lid laid out as in the existing boxes.
- Values estimated from photos are marked `PLACEHOLDER` in the file. Keep the marker until someone has checked them against the real part, and mention it in the README section.

## Generated files

- `*.stl`, `*.3mf` and similar exports are gitignored; do not commit them. Local `stl/` folders are the author's export output.
- Exception: every file in `3mf/` is committed. It holds the author's Bambu Studio projects, one per model, with the parts laid out on plates and the print settings from the README. Link each one from its README section. Bambu Studio stores the signed-in account in the file; run `python tools/clean_3mf.py 3mf/*.3mf` before committing to blank it (`--check` only reports). When a model's parts change, say in the PR that its 3MF is out of date until the author exports it again.
- `images/*.png` are committed preview renders referenced from `README.md`. Re-render them when a model's look changes.
- `docs/*.html` are committed interactive 3D guides linked from `README.md`. They hold a snapshot of the part geometry and hand-written sizes, so update them when the model or its default parameters change. The skill `.claude/skills/interactive-3d-guide` describes how they are built and has the scripts: `build_guide.py` rebuilds a guide's part geometry from the model, `shot.py` takes screenshots of its views.

## GitHub Pages

- `.github/workflows/pages.yml` publishes `README.md` as the start page, plus every HTML file and image in the repo, to https://barokai.github.io/open-scad-models/ on each push to `main`. Pull requests only build the site. `_config.yml` holds the title and the files left out.
- `assets/css/style.scss` loads the Primer theme and adds a dark variant that follows `prefers-color-scheme`. Keep new page styling there.
- A new HTML page is published without further setup. Link it from `README.md` with its full Pages URL, because GitHub shows only the source of HTML files.

## Checking a change

- Render with the OpenSCAD CLI (`openscad -o out.stl file.scad`, add `-D 'view="print"'` for the print layout). The file must render without errors or `assert` failures in every `view` it offers. A render can be slow for the outdoor shield.
- Look at the result (assembly view for fit, print view for orientation and overhangs) rather than only checking that it compiles.

## Docs

- Update `README.md` in the same change as a model changes: new or changed parameters, dimensions, hardware list, print settings.
- Add each new model section to the **Contents** list at the top of `README.md`. Anchors are the heading text in lower case without backticks and dots (the heading `` ### `foo-bar.scad` `` gets `#foo-barscad`); GitHub and the Pages site produce the same ones.
- Each model has a README section with an image, the main dimensions, key parameters, hardware and printing notes. Follow the existing sections.
- Several boxes belong to ESPHome devices in the separate repo `esphome-configs` (`somfy-blinds`, `cellar-climate-monitor`). Board dimensions and wiring come from there; keep the two in step.

## Git

- Default branch `main`, changes via pull request, squash merge (PR title becomes the commit title), delete the branch after merging.
- Conventional Commits: `type(scope): subject`, English, imperative, no trailing period, first line max 72 characters. The scope is optional.
- Types: `feat` (new capability), `fix` (bug, security, runtime dependency update), `docs`, `refactor`, `perf`, `test`, `build` (toolchain, dev dependencies), `ci` (workflows, Renovate config), `style`, `revert`. Avoid `chore`; use it only if no other type fits.
- Breaking change: `!` after the type or scope, e.g. `feat(api)!: drop v1`.
- PR description: compact, 2-6 lines or bullets with what and why and how it was verified. No filler sections.
