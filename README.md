# OpenSCAD Models

Parametric 3D-printable models written in [OpenSCAD](https://openscad.org/).

## Models

### `circular-lid.scad`

<img src="images/circular-lid.png" alt="Circular lid with internal snap-fit ridges" width="400">

A parametric circular lid/cap with internal printable snap-fit ridges.

- Inner diameter: 125 mm, total height: 14 mm (both adjustable)
- Wall and base thickness: 1.5 mm
- 3 internal ridges with 45° self-supporting ramps for snap-fit retention, no supports needed when printing
- Key parameters: `inner_diameter`, `total_height`, `wall_thickness`, `base_thickness`, `ridge_count`, `ridge_inset`, `ridge_height`, `ridge_spacing`, `top_margin`

### `planter-inner-box.scad`

<img src="images/planter-inner-box.png" alt="Planter inner box with drainage holes and grip tabs" width="400">

A rounded rectangular planter liner with drainage holes and printable grip tabs.

Also published on MakerWorld as the [Universal Modular Planter Insert](https://makerworld.com/en/models/3210091-universal-modular-planter-insert#profileId-3633540) (images, remixes, and an online customizer available there).

- Outer footprint: ~69 x 69 x 90 mm (sized with a 0.5 mm clearance offset for fitting inside an outer pot)
- Wall thickness: 2 mm, with rounded top corners (8 mm) and bottom edges (4 mm)
- Grid of 2.5 mm diameter drainage holes punched through the floor
- Two opposing chamfered grip tabs at the rim (support-free 45° underside)
- Key parameters: `outer_w`, `outer_d`, `total_h`, `wall`, `corner_r`, `bottom_r`, `grip_w`, `grip_inward`, `hole_r`, `hole_spacing`

### `soundbar-wall-bracket.scad`

<img src="images/soundbar-wall-bracket.png" alt="Soundbar wall bracket" width="400">

Wall bracket for the Sony HT-S350 soundbar (SA-S350 bar, 2.4 kg). Print two identical parts. The bar stands on a padded shelf and hooks onto a screw in the bracket through its rear keyhole.

- 30 mm wide, 88 mm tall, 110 mm deep at the default wall gap
- Wall gap adjustable from 25 to 50 mm (`wall_gap`, default 50 mm)
- Notch for the knobs on the back of the bar, optional front lip (`lip_enabled`)
- Hardware per bracket: two 5 mm countersunk screws (slotted ±3 mm) and one 4 × 30 mm pan-head screw for the keyhole
- Key parameters: `bar_h`, `bar_d`, `wall_gap`, `shelf_under`, `bracket_w`, `keyhole_spacing`, `peg_screw_len`, `knob_enabled`, `lip_enabled`
- Set `view = "assembly"` to preview both brackets with the soundbar and wall

**Printing:** the STL is already in print orientation (lying on its side), no supports needed. Use PETG or ASA, at least 4 perimeters, 30–40 % infill.

**Mounting** (default settings):

1. Place the bracket centres 737 mm apart. The upper screw sits 20 mm above the bar's bottom edge, the lower one 34 mm below it.
2. Screw both brackets to the wall.
3. Turn the keyhole screw into the post until its head is 10–11 mm from the post face.
4. Add felt pads, hook the bar onto the screw heads about 9 mm above the shelf, then lower it.

## Usage

1. Install [OpenSCAD](https://openscad.org/downloads.html), or use the [OpenSCAD2 online editor](https://ochafik.com/openscad2) to run these files directly in the browser without installing anything.
2. Open a `.scad` file and adjust the parameters near the top as needed.
3. Render (F6) and export to STL for slicing/printing.
