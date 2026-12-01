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

Wall bracket for the Sony HT-S350 soundbar (SA-S350 bar speaker, 900 × 64 × 88 mm, 2.4 kg). The 64 mm height includes about 4 mm of feet. The feet sit outside the bracket area, so the 60 mm body rests directly on the shelf (`bar_h` = 60), and all heights count from the body's underside. It holds the bar 25–50 mm off the wall (`wall_gap`, default 50 mm). Print two; both are identical because the profile is symmetric, so there is no separate left and right part.

- **Wall fixing:** 2 screws per bracket (5 mm countersunk, 6 mm plugs, concrete or brick). The holes are slotted for ±3 mm height adjustment.
  - Upper screw: 20 mm above the bar's bottom. You reach it with a screwdriver through a tunnel in the post.
  - Lower screw: 34 mm below the bar's bottom.
- **Holding the bar:**
  - A padded shelf reaches 60 mm under the 88 mm deep bar (`shelf_under`, 30–88 mm).
    - That puts it 16 mm past the bar's centre of gravity (assumed at 44 mm, `bar_cog_from_rear`), so the bar stands on the shelf by itself and the keyhole screws only keep it from being bumped off.
    - With less than 10 mm past the centre of gravity (`cog_margin`), the render warns that the bar leans on the keyhole screws instead.
    - A shelf longer than the bar is rejected.
  - The bar's back rests against a padded post.
  - A 4 mm screw in the post hooks into the bar's rear keyhole (keyholes are 737 mm apart, so each bracket centre is 81.5 mm from the bar's end).
  - A front lip is optional (`lip_enabled`) and off by default.
  - The bar's back has a small knob below each keyhole, 12 mm wide, 46–49 mm below the top edge and sticking out about 6.5 mm. A notch across the full width of the post face makes room for it, so the bar sits flat against the post.
    - The notch is 8 mm deep and spans 9.5–24 mm above the shelf: the knob's resting position plus the 8.5 mm you lift the bar while hooking it onto the screws, plus 1.5 mm clearance.
    - It's calculated from `knob_top_from_top`, `knob_bot_from_top`, `knob_protrusion` and `knob_clear`. Setting `knob_enabled = false` disables it.
- **Wall gap:** `wall_gap` sets the distance from the bar's back to the wall, within a checked range. Rendering stops with an error if the value is out of range.
  - **Minimum (25 mm by default):** set by the bracket itself. The post has to hold the pilot hole for the keyhole screw. Its depth is screw length (`peg_screw_len` = 30 mm) minus protrusion (`peg_protrusion` = 10.5 mm) plus 2 mm tip clearance, which is 21.5 mm. Behind it the post keeps 3 mm of solid wall (`post_back_skin`). That totals 24.5 mm, rounded up to 25 mm.
  - **Cables:** they only need `cable_space` = 5 mm, because the plugs sit in a recess in the bar, so they don't push the minimum up.
  - **Longer keyhole screw:** this raises the minimum automatically.
  - **Cable channel:** a gap smaller than the wall channel (`cable_channel_d` = 40 mm) only prints a warning, since the channel is in the middle and the brackets are at the ends.
  - **Maximum (50 mm):** the original design distance (`wall_gap_max`).
- **Size:** 30 mm wide, 88 mm tall (45 mm below to 43 mm above the bar's bottom), 110 mm deep at the default gap, 85 mm at the minimum (`wall_gap` + `shelf_under`). Nothing reaches above the bar's top edge.
- **Pads:** 1 mm deep recesses for felt or rubber pads: 56 × 26 mm on the shelf and 15 × 26 mm on the post face, above the knob notch.
- **Strength:** each bracket carries 1.2 kg. At a 3× safety factor the moment at the wall is about 3.3 Nm. That gives under 1 MPa bending stress in the plastic and about 50 N pull on the upper screw.
- **Key parameters:** `bar_h`, `bar_d`, `wall_gap`, `wall_gap_max`, `cable_space`, `cable_channel_d`, `peg_screw_len`, `peg_protrusion`, `keyhole_spacing`, `keyhole_from_top`, `keyhole_slot_top`, `peg_margin`, `bracket_w`, `below_limit`, `shelf_under`, `bar_cog_from_rear`, `upper_screw_v`, `lower_screw_v`, `slot_travel`, `screw_head_d`, `pad_depth`, `knob_enabled`, `knob_top_from_top`, `knob_bot_from_top`, `knob_protrusion`, `lip_enabled`, `lip_h`.
- **Preview:** set `view = "assembly"` to see both brackets with the soundbar, wall, cable channels and TV as transparent ghosts.

**Printing:** the STL comes out already in print orientation, lying on its side. Layers run along the arm and the wall plate, so the load never pulls layers apart. No supports are needed: the 90° countersinks are 45° overhangs, and the screw tunnels need only short bridges of 6 to 10 mm. Use PETG or ASA, at least 4 perimeters, and 30–40 % infill.

**Mounting** (heights are from the floor, with the bar's bottom at 700 mm):

1. Centre the brackets 737 mm apart, centred under the TV. Mark the screw centres at 720 mm and 666 mm.
2. Drill 6 mm holes, insert the plugs, and fix each bracket with 5 mm countersunk screws. Drive the upper screw through the tunnel in the post.
3. Turn a 4 × 30 mm pan-head screw (or set `peg_screw_len` to the length you use) into the post's pilot hole until its head is 10–11 mm from the post face. This is the same distance Sony specifies from the wall.
4. Stick the felt pads into the recesses.
5. Hold the bar about 9 mm above the shelf, slide the large keyhole openings over the screw heads, then lower the bar onto the shelves.

## Usage

1. Install [OpenSCAD](https://openscad.org/downloads.html), or use the [OpenSCAD2 online editor](https://ochafik.com/openscad2) to run these files directly in the browser without installing anything.
2. Open a `.scad` file and adjust the parameters near the top as needed.
3. Render (F6) and export to STL for slicing/printing.
