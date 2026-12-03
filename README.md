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

### `somfy-blinds-enclosure.scad`

<img src="images/somfy-blinds-enclosure.png" alt="Somfy blinds controller enclosure with NodeMCU-32S and CC1101" width="400">

Wall box for the ESPHome "somfy-blinds" controller: a NodeMCU-32S (USB-C) wired to a CC1101 433 MHz module ("433M V2.0") with 8 female-female Dupont jumpers. Base and snap-on lid.

- 51 × 54 mm on the wall, 35 mm deep (default settings)
- Boards side by side: NodeMCU on the left with USB-C at the bottom, CC1101 on the right next to the header that carries 7 of the 8 wires. The antenna points up. The jumpers stay short (longest about 80 mm, so 10 cm jumpers fit).
- Both boards stand on pillars (pins down), and the Dupont plugs hang into the space below. The CC1101 sits on two snug pegs in its mounting holes, between a lip on its left edge and the right wall. Posts on the lid hold both boards down.
- The antenna and USB-C slots are open towards the lid. The CC1101 drops in with the antenna already screwed on (the SMA jack passes the wall, the antenna nut stays outside), and a notch on the lid clamps the jack from above. The USB-C slot is sized for an 11 × 6 mm plug (`usb_plug_w`, `usb_plug_h`; set them to your cable), and a tongue on the lid rests on the plug. The NodeMCU lifts out with the cable still plugged in.
- BOOT/EN: 4 mm holes in the lid, so you can press them with a paperclip
- Ventilation: 4 slots in the lid over the ESP32 module, 3 low and 3 high slots in each side wall
- Wall mounting: one 4 mm countersunk screw (head up to 8 mm, e.g. 4 × 30 mm with a 6 mm plug) in the centre of the floor. Mount the empty base first, then put the boards in.
- Lid: friction skirt with snap ridges, lever it off at the notch in the bottom edge
- Key parameters: `jumper_len`, `dupont_housing_l`, `header_spacer_h`, `wire_bend`, `nm_l`, `nm_w`, `nm_btn_dx`, `nm_btn_y`, `cc_l`, `cc_w`, `cc_hole_from_sma`, `cc_hole_spacing`, `cc_peg_d`, `sma_jack_d`, `sma_clear`, `sma_axis_h`, `usb_plug_w`, `usb_plug_h`, `snap_depth`, `wall`, `fit`
- Set `view = "assembly"` to preview the boards and wires inside, with the lid lifted by `explode`

**Printing:** `view = "print"` lays out the base (floor down) and the lid (outer face down); `view = "base"` or `"lid"` exports one part in the same orientation. No supports needed. PLA or PETG, 0.2 mm layers, 3 perimeters. Print the lid first and test the snap fit; if it is too tight, raise `fit` (default 0.2 mm).

Shared modules used here (rounded box, countersunk hole, vent slots, snap ridge) are in [`lib/enclosure-parts.scad`](lib/enclosure-parts.scad), for use in other enclosures.

## Usage

1. Install [OpenSCAD](https://openscad.org/downloads.html), or use the [OpenSCAD2 online editor](https://ochafik.com/openscad2) to run these files directly in the browser without installing anything.
2. Open a `.scad` file and adjust the parameters near the top as needed.
3. Render (F6) and export to STL for slicing/printing.
