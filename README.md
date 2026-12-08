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

### `cellar-climate-indoor-box.scad`

<img src="images/cellar-climate-indoor-box.png" alt="Cellar climate monitor indoor box with NodeMCU-32S, DHT20 sensor chamber and LEDs" width="400">

Indoor box for the ESPHome "cellar-climate-monitor": a NodeMCU-32S (USB-C) with 10 female-female Dupont jumpers to the indoor AZ DHT20-I2C module, FPC-4P adapter 1 (inside end of the flat cable through the window seal) and a green and a red 5 mm LED. Base and snap-on lid, same construction as the somfy box.

- 49 × 81 mm on the wall, 35 mm deep (default settings)
- NodeMCU on the left with USB-C at the bottom, standing on pillars with the Dupont plugs hanging below it. The USB-C plug stays inside the box, and only the cable leaves through a slot in the bottom wall.
- Sensor chamber bottom right, below the ESP32 and walled off from it, vented through the right wall, the bottom wall and the lid. The DHT20 sits on a peg in its mounting hole, with its in-line plugs passing through a notch in the chamber's top wall. A tongue on the lid closes the notch.
- FPC-4P adapter top right on two pegs that poke through its holes, connector at the top. Its header pins are bent flat, so the Dupont plugs lie along the board towards the sensor chamber; the board sits high enough for them to pass over the DHT20's plugs (`fpc_hdr_flat`, `fpc_plug_clear`). The flat cable bends up along the top wall and leaves through a 5 × 0.6 mm notch in the rim, under the lid.
- LEDs press-fit in 5.1 mm lid holes, just above the sensor chamber
- BOOT/EN paperclip holes and vent slots over the ESP32 module, as in the somfy box
- Mounting: one 4 mm countersunk screw in the floor (`screw_hole`), or double-sided foam tape on the flat back
- Key parameters: `dht_l`, `dht_w`, `dht_hole_d`, `dht_hole_from_hdr`, `dht_body`, `fpc_l`, `fpc_w`, `fpc_hole_d`, `fpc_hole_from_con`, `fpc_hole_spacing`, `fpc_hdr_from_con`, `fpc_hdr_flat`, `fpc_plug_clear`, `led_d`, `led_fit`, `usb_plug_l`, `usb_cable_d`, `ffc_notch_w`, `jumper_len`, `fit`
- Values marked `PLACEHOLDER` in the file (DHT20 hole, header and sensor body; FPC-4P holes and header) were estimated from photos. Check them against the boards before printing.
- Set `view = "assembly"` to preview the boards, plugs, flat cable and LEDs, with the lid lifted by `explode`

**Printing:** `view = "print"` lays out the base (floor down) and the lid (outer face down). `view = "base"` or `"lid"` exports one part. No supports needed. PLA, 0.2 mm layers, 3 perimeters.

### `cellar-climate-outdoor-shield.scad`

<img src="images/cellar-climate-outdoor-shield.png" alt="Cellar climate monitor outdoor radiation shield, cut open: louvre rings, mast with the DHT20, printed pins" width="400">

Radiation shield (Stevenson-screen style) for the outdoor AZ DHT20-I2C module of the "cellar-climate-monitor". It stands on a sill or is taped down, and the cable comes in from below after a downward drip loop.

- 96 mm diameter, 93 mm tall including the stand (default settings)
- Parts: stand (foot ring with three columns), base (vented plate with a mast), 5 identical louvre rings, roof, 3 pins with hex nuts
- The DHT20 sits on the mast with the sensor facing out and the plugs hanging down. Fix it with an M2.5 (or M2) self-tapping screw, 6–8 mm long.
- FPC-4P adapter 2 stays outside the shield by default (`fpc_inside = false`), somewhere out of the rain. Its four Dupont wires come up through a 6 mm hole in the plate; the plugs pass it one at a time. With `fpc_inside = true` the adapter sits on the front of the mast instead, above a slot for the flat cable.
- Held together by 3 printed pins (92 mm plus a head that rests on the roof) and 3 printed hex nuts that press onto the pin ends in the stand's nut pockets. `rod_type = "m3"` switches to 3 × M3 threaded rod (about 96 mm, a nut at each end) or 3 × M3 × 90 screws.
- Mounting: stand it on the sill, or put outdoor double-sided tape under the foot ring
- Key parameters: `fpc_inside`, `wire_hole_d`, `rod_type`, `pin_d`, `pin_press`, `ring_n`, `ring_h`, `louvre_r`, `louvre_in`, `roof_over`, `stand_h`, `rod_r`, `board_screw_d`, plus the same board dimensions as the indoor box
- Set `view = "assembly"` to preview the stack with the boards (spread out by `explode`), or `view = "section"` for the closed stack cut open

**Printing:** white PETG or ASA (PLA softens in the sun). `view = "print"` lays out stand, base, one ring, the roof and the pins; `view = "stand"`, `"base"`, `"ring"`, `"roof"` or `"pins"` exports one part. Print 5 rings. Stand, base and rings print upright, the roof upside down on its flat top, the pins lying flat (they have a flat underside) with the nuts upright. If the pins are too tight in the rod holes, lower `pin_d` (default 2.8 mm in 3.4 mm holes); if the nuts are too tight or too loose on the pins, change `pin_press`. No supports needed: the louvres and the roof skirt slope at 40–43°, and the standoffs and screw holes on the mast are teardrop-shaped.

## Usage

1. Install [OpenSCAD](https://openscad.org/downloads.html), or use the [OpenSCAD2 online editor](https://ochafik.com/openscad2) to run these files directly in the browser without installing anything.
2. Open a `.scad` file and adjust the parameters near the top as needed.
3. Render (F6) and export to STL for slicing/printing.
