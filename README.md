# OpenSCAD Models

Parametric 3D-printable models written in [OpenSCAD](https://openscad.org/).

## Models

### `circular-lid.scad`

A parametric circular lid/cap with internal printable snap-fit ridges.

- Inner diameter: 125 mm, total height: 14 mm (both adjustable)
- Wall and base thickness: 1.5 mm
- 3 internal ridges with 45° self-supporting ramps for snap-fit retention, no supports needed when printing
- Key parameters: `inner_diameter`, `total_height`, `wall_thickness`, `base_thickness`, `ridge_count`, `ridge_inset`, `ridge_height`, `ridge_spacing`, `top_margin`

### `planter-inner-box.scad`

A rounded rectangular planter liner with drainage holes and printable grip tabs.

Also published on MakerWorld as the [Universal Modular Planter Insert](https://makerworld.com/en/models/3210091-universal-modular-planter-insert#profileId-3633540) (images, remixes, and an online customizer available there).

- Outer footprint: ~69 x 69 x 90 mm (sized with a 0.5 mm clearance offset for fitting inside an outer pot)
- Wall thickness: 2 mm, with rounded top corners (8 mm) and bottom edges (4 mm)
- Grid of 2.5 mm diameter drainage holes punched through the floor
- Two opposing chamfered grip tabs at the rim (support-free 45° underside)
- Key parameters: `outer_w`, `outer_d`, `total_h`, `wall`, `corner_r`, `bottom_r`, `grip_w`, `grip_inward`, `hole_r`, `hole_spacing`

### `soundbar-wall-bracket.scad`

Wall bracket for the Sony HT-S350 soundbar (SA-S350 bar speaker, 900 × 64 × 88 mm, 2.4 kg). It holds the bar 50 mm off the wall, leaving room for a cable channel behind it. Print two; both are identical because the profile is symmetric, so there is no separate left and right part.

- **Wall fixing:** 2 screws per bracket (5 mm countersunk, 6 mm plugs, concrete or brick). The holes are slotted for ±3 mm height adjustment.
  - Upper screw: 22 mm above the bar's bottom. You reach it with a screwdriver through a tunnel in the post.
  - Lower screw: 34 mm below the bar's bottom.
- **Holding the bar:**
  - A padded shelf reaches 40 mm under the bar.
  - The bar's back rests against a padded post.
  - A 4 mm screw in the post hooks into the bar's rear keyhole (keyholes are 737 mm apart, so each bracket centre is 81.5 mm from the bar's end).
  - A front lip is optional (`lip_enabled`) and off by default.
- **Size:** 30 mm wide, 92 mm tall (45 mm below to 47 mm above the bar's bottom), 90 mm deep. Nothing reaches above the bar's 64 mm top edge.
- **Pads:** 1 mm deep recesses for felt or rubber pads: 36 × 26 mm on the shelf and 43 × 26 mm on the post face.
- **Strength:** each bracket carries 1.2 kg. At a 3× safety factor the moment at the wall is about 3.3 Nm. That gives under 1 MPa bending stress in the plastic and about 50 N pull on the upper screw.
- **Key parameters:** `bar_h`, `bar_d`, `wall_gap`, `keyhole_spacing`, `keyhole_from_top`, `keyhole_slot_top`, `peg_margin`, `bracket_w`, `below_limit`, `shelf_under`, `upper_screw_v`, `lower_screw_v`, `slot_travel`, `screw_head_d`, `pad_depth`, `lip_enabled`, `lip_h`.
- **Preview:** set `view = "assembly"` to see both brackets with the soundbar, wall, cable channels and TV as transparent ghosts.

**Printing:** the STL comes out already in print orientation, lying on its side. Layers run along the arm and the wall plate, so the load never pulls layers apart. No supports are needed: the 90° countersinks are 45° overhangs, and the screw tunnels need only short bridges of 6 to 10 mm. Use PETG or ASA, at least 4 perimeters, and 30–40 % infill.

**Mounting** (heights are from the floor, with the bar's bottom at 700 mm):

1. Centre the brackets 737 mm apart, centred under the TV. Mark the screw centres at 722 mm and 666 mm.
2. Drill 6 mm holes, insert the plugs, and fix each bracket with 5 mm countersunk screws. Drive the upper screw through the tunnel in the post.
3. Turn a 4 × 30–35 mm pan-head screw into the post's pilot hole until its head is 10–11 mm from the post face. This is the same distance Sony specifies from the wall.
4. Stick the felt pads into the recesses.
5. Hold the bar about 9 mm above the shelf, slide the large keyhole openings over the screw heads, then lower the bar onto the shelves.

## Usage

1. Install [OpenSCAD](https://openscad.org/downloads.html), or use the [OpenSCAD2 online editor](https://ochafik.com/openscad2) to run these files directly in the browser without installing anything.
2. Open a `.scad` file and adjust the parameters near the top as needed.
3. Render (F6) and export to STL for slicing/printing.
