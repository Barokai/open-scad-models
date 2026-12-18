# OpenSCAD Models

Parametric 3D-printable models written in [OpenSCAD](https://openscad.org/).

This page and the interactive 3D guides are also available at [barokai.github.io/open-scad-models](https://barokai.github.io/open-scad-models/). How the guides are made, with a template and scripts to build new ones: [`.claude/skills/interactive-3d-guide`](https://github.com/Barokai/open-scad-models/blob/main/.claude/skills/interactive-3d-guide/SKILL.md).

**Contents**

- [Models](#models)
  - [`circular-lid.scad`](#circular-lidscad)
  - [`planter-inner-box.scad`](#planter-inner-boxscad)
  - [`soundbar-wall-bracket.scad`](#soundbar-wall-bracketscad)
  - [`somfy-blinds-enclosure.scad`](#somfy-blinds-enclosurescad)
  - [`cellar-climate-indoor-box.scad`](#cellar-climate-indoor-boxscad)
  - [`cellar-climate-outdoor-shield.scad`](#cellar-climate-outdoor-shieldscad)
  - [`flexispot-pc-holder.scad`](#flexispot-pc-holderscad)
  - [`flexispot-subwoofer-cradle.scad`](#flexispot-subwoofer-cradlescad)
- [Usage](#usage)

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

### `flexispot-pc-holder.scad`

<img src="images/flexispot-pc-holder.png" alt="PC holder on a FlexiSpot E7 Flow leg with casters: arms and caps on the foot, path of the Velcro loop, the finished setup, and the view from below" width="800">

**[Interactive 3D assembly guide](https://barokai.github.io/open-scad-models/docs/flexispot-pc-holder.html)** ([source](docs/flexispot-pc-holder.html)): shows the default parameters, steps through the assembly and marks where to measure.

Holds a desktop PC (210 × 470 × 450 mm, 12–15 kg) to the left of the right leg of a FlexiSpot E7 Flow desk on casters. The PC stands with its own feet on two arms clamped to the foot of the desk, so it rolls along with the desk and nothing touches the floor. A top bracket and a Velcro loop keep it from tipping. Nothing is drilled.

- **Arms (2):** one behind and one in front of the column, 290 mm long and 24 mm thick, 45 mm above the floor. They reach below the foot, and a 5 mm raised pad fills the recess in the middle of its underside, so the arm presses on the flat middle and not only on the edge next to the PC. Raised edges keep the PC in place, and the space between the arms stays open for the bottom intake and the dust filter.
- **Caps (2):** grip over the foot, follow its slope and hook under its far edge, with 2 mm of play above the hook so they go on even if the foot is a little thicker than set. Two M5 screws each pull cap and arm together. The rear clamp sits 66–108 mm behind the column, between the desk's power plug and the caster; the front clamp 212–254 mm in front of it.
- **Top bracket and counter-clamp:** clamp around the fixed part of the column at the top edge of the PC (526 mm above the floor; the moving part starts at 620 mm). The ledge reaches 30 mm over the PC.
- **Velcro loop:** up through the slot in the bracket, over the PC, down the glass side and back under the PC
- Key parameters: `foot_z`, `foot_w`, `foot_rear_at`, `foot_rear_t`, `foot_front_at`, `foot_front_t`, `foot_recess`, `foot_rim`, `hook_play`, `nut_af`, `foot_rear`, `foot_front`, `caster_in`, `caster_sweep`, `col_x`, `col_y`, `col_fixed_h`, `pc_w`, `pc_d`, `pc_h`, `pc_foot_h`, `pc_feet_in`, `arm_len`, `arm_t`, `ledge_l`, `strap_w`
- Values marked `PLACEHOLDER` in the file were read from a photo (rear foot thickness, foot height and lengths, casters, how close to the edges the recess in the underside starts) or estimated (the PC's feet). Measure them before printing. The front foot thickness was measured on a mounted desk: 20.5 mm at 212 mm and 17.5 mm at 267 mm from the column, about 1 mm more than the photo showed. For the slope of the foot, measure its thickness at its edge at the four points given by `foot_rear_at` and `foot_front_at`; no angle is needed.
- If a cap and its arm close like a wedge instead of flat, or a cap only fits further away from the column, the foot is thicker there than set: raise the matching value in `foot_rear_t` or `foot_front_t` and print the cap again. Moving the cap outwards instead also moves the arm, and the PC then has that much play between the raised edges.
- The file stops with a message if an arm is in the way of a caster, the bracket sits on the moving part of the column, the arm screws have the wrong length, or the raised pad below the foot gets too short
- Set `view = "assembly"` to preview everything in place, with desk leg, casters, PC, strap, rubber and felt

**Hardware:** four M5 × 40 mm (arms) and two M5 × 25 mm (bracket) socket head screws, six M5 nuts, 25 mm wide Velcro strap (about 1.6 m, the exact length is echoed when rendering), 1 mm solid rubber for the foot (on the raised pad of each arm and inside the top of each cap), 2 mm felt for the bracket (below the ledge and on the side facing the PC). Foam rubber squashes under the load; use solid rubber.

<img src="images/flexispot-pc-holder-pads.png" alt="Where the rubber and felt go: left, arms pulled out and caps lifted, with rubber on the raised pad of each arm and on top of the foot inside each cap; right, the top bracket lifted, with felt below the ledge and on the side facing the PC" width="800">

**Printing:** PETG, no supports. The arms and caps carry the PC, so print them with the settings below; the same settings work for the bracket and counter-clamp, though 4 walls and 20–30 % infill would be enough there. In Bambu Studio they are in the **Prepare** tab, right-hand panel, **Process** (switch on **Advanced** if a setting is hidden; right-click a part → **Add settings** to change it for that part only):

| Setting | Value | Where in Bambu Studio |
|---|---|---|
| Filament | PETG | Filament list, left panel |
| Layer height | 0.2 mm | Process → Quality |
| Wall loops | 5 | Process → Strength → Walls |
| Top shell layers | 5 | Process → Strength → Top/bottom shells |
| Bottom shell layers | 5 | Process → Strength → Top/bottom shells |
| Sparse infill density | 40 % or more | Process → Strength → Sparse infill |
| Sparse infill pattern | Gyroid | Process → Strength → Sparse infill |
| Enable support | off | Process → Support |

Keep the print orientation of the exported parts, so that the load runs along the layers: arms flat, caps on their side, the top bracket upside down with its ledge on the bed, the counter-clamp on its bottom face. The arms are 290 mm long and need a bed of at least 240 × 240 mm; turn them about 45° to lie diagonally, one arm per plate.

**Bambu Studio project:** [`3mf/flexispot-pc-holder.3mf`](3mf/flexispot-pc-holder.3mf) has all six parts in print orientation on five plates (top bracket, counter-clamp, rear arm, front arm, both caps) with the settings above and 50 % infill. It is set up for a Bambu Lab X2D with a 0.4 mm nozzle and Bambu PETG Basic; for another printer, pick yours in the **Prepare** tab and keep the changed process settings when Bambu Studio asks.

`view = "print"` shows all parts in print orientation (452 × 235 mm, more than one plate); `"arm_rear"`, `"arm_front"`, `"cap_rear"`, `"cap_front"`, `"bracket"` or `"counter_clamp"` exports one part. Print one cap first and test it on the foot: without the rubber pads, the lower end of its screw side should be about flush with the underside of the foot. The nut pockets are 8.1 mm across flats (`nut_af`), so M5 nuts (8.0 mm) press in and do not fall out while you mount the arms. `view = "nut_test"` is a small test piece with pockets of 8.0, 8.1 and 8.2 mm, marked with 1, 2 and 3 notches; print it like the arms and set `nut_af` to the one that holds the nut firmly.

**Mounting:**

1. Press the nuts into the pockets on the underside of the arms. Hook a cap under the far edge of the foot, swing it down, push the arm under the foot and screw both together. Hold the arm a little low while you push it in, so its raised pad passes under the edge of the foot, then lift it into the recess. Repeat for the other arm.
2. Load the arms with a test weight of about 20 kg for a day before the PC goes on.
3. Put the PC on the arms, glass side away from the column.
4. Thread the strap through the bracket, put the bracket on the column above the PC, lower it until the ledge rests on the PC, and screw on the counter-clamp.
5. Close the strap around the PC. To take the PC out, open the strap, loosen the screws and push the bracket up.

The two-part column clamp with a Velcro strap is inspired by the [PC holder for FlexiSpot](https://makerworld.com/de/models/2666574-pc-holder-for-flexispot) on MakerWorld.

### `flexispot-subwoofer-cradle.scad`

<img src="images/flexispot-subwoofer-cradle.png" alt="Seen from the back-left corner: subwoofer hanging from a printed hanger clamped to the sloped L bracket behind the left desk column, held by two Velcro straps that meet in two rings on its fabric front" width="800">

Hangs the subwoofer of a Logitech Z533 (265 × 255 × 195 mm, 4 kg) under the rear of the desktop of the same FlexiSpot E7 Flow, behind the left column. It is clamped to the sloped L bracket that continues the leg's top rail towards the back of the desk, so it rises and lowers with the desktop and nothing is drilled. The fabric front faces the left edge of the desk, the jacks face the middle of the desk, so the plugs have room, and the driver on the side faces the front, towards the column. The 3.5 mm cable from the PC and the power cable need a loop of about 40 cm for the travel between sitting (71 cm) and standing (108 cm).

**[Mounting guide with sketches](https://barokai.github.io/open-scad-models/docs/flexispot-subwoofer-cradle.html)** ([source](docs/flexispot-subwoofer-cradle.html)): top view, how the straps run round the hanger, and how to thread the rings.

<img src="images/flexispot-subwoofer-strap-routing.svg" alt="Sketch seen from the seat: the back strap hooks round the bar on the jack side, runs down, under the subwoofer and up the fabric front to two rings; the front strap hooks round the bar on the fabric side and is cinched in the rings" width="560">

- **Hanger:** a 221 × 144 mm deck that lies on the subwoofer's top (through felt), with a fixed jaw standing up from it. The vertical side (web) of the L bracket goes between the fixed jaw and a loose jaw, both lined with rubber, and two M5 bolts below the web's lower edge pull the jaws together. A ledge at the foot of the fixed jaw stops the loose jaw so the two stay parallel. The L's flat strip points inwards and its web is the outer edge; the fixed jaw sits on the outside of the web and the loose jaw under the flat strip. The jaws grip the web 120–175 mm behind the column centre and end 7 mm below the desktop, clear of the flat strip.
- **Straps (2):** the bracket and the jaws stand in the middle of the deck, so no strap can run over the top. Each strap hooks round the bar at one end of the deck: up through the slot next to the subwoofer, over the bar, down the outside and stuck back onto itself. The back strap, about 80 cm, carries two rings; it runs down the jack side, under the subwoofer and up the fabric front, where the rings sit a third of the way up. The front strap, about 50 cm, runs down the fabric front, through both rings, back over the first and through the second, and is pulled up tight. Under load the rings lock the strap. The deck covers the middle 144 mm of the subwoofer's top (120–264 mm behind the column centre), which keeps it from tipping forwards or backwards.
- **Safety loop:** a short Velcro strap (20 mm wide, at most 2 mm thick, about 30 cm) runs through a tunnel on the deck just behind the jaws, up the outside of the web, between the flat strip and the desktop and down its inner edge. It hangs slack and only carries the subwoofer if the clamp ever slips. The hanger was first planned for the right leg, where the flat strip points the other way, so the tunnel sits on the outside of the web.
- **Hook jaw (second version of the loose jaw; the fit test fits, full jaw not printed yet):** the same jaw with a hook that runs along the underside of the flat strip, round its free edge and 20 mm back over its top, into the gap between the strip and the desktop. The lip is 2.7 mm thick with 0.4 mm clearance above it and below it; the slot for the strip is 2.8 mm high, and the hook leaves 1 mm at the strip's edge. It holds the hanger even if the bolts loosen. It is fitted like the plain jaw: push it onto the strip from the inside, then tighten the bolts. A chamfer at its top clears the bend of the L.

  <img src="images/flexispot-subwoofer-hook-jaw.png" alt="Section through the jaws, seen along the bracket: the fixed jaw (orange) on the outside of the web, the hook jaw (red-orange) on the inside, under the flat strip, round its edge and with a thin lip over its top, below the desktop" width="600">
- **Position:** the subwoofer hangs 62–317 mm behind the column centre and 50 mm left to 145 mm right of it, 3 mm inside the rear edge of the desktop. At 71 cm it hangs 355–620 mm above the floor, at 108 cm 725–990 mm.
- Key parameters: `desk_top` (assembly view only), `wing_tip`, `wing_l`, `wing_t`, `wing_ref`, `wing_ref_d`, `wing_slope`, `web_x`, `flange_w`, `desk_t`, `desk_back`, `sub_x0`, `sub_y0`, `clamp_y`, `deck_y`, `jaw_t`, `jaw_clear`, `strap_w`, `safety_w`, `safety_t`, `ring_up` (assembly view only), `jaw_style` (assembly view only), `strip_gap`, `lip_l`, `hook_c`, `hook_cx`, `arm_up`
- Measured: the bracket is an L of about 3 mm sheet, about 165 mm long, its tip about 175 mm behind the column's back face, its web 40 mm deep 90 mm behind the end of the rail, its flat strip about 30 mm wide (the model uses 32 mm, from the second fit test of the hook jaw) with a gap of at least 3.5 mm above it (from the first fit test) and no screws where the jaws sit; the desktop's rear edge is about 285 mm behind the column's back face. Values marked `PLACEHOLDER` are still estimated from photos: how steeply the web's lower edge rises towards the tip, where the web sits left/right of the column centre, the desktop thickness, and the rail (assembly view only). The hanger tolerates a few millimetres of difference: it simply sits a little higher or lower on the web.
- The file stops with a message if the subwoofer hits the column or sticks out behind the desktop, the jaws are not on the bracket or the web is too shallow there, the jaws, the strap bar or the safety tunnel do not fit on the deck, the safety strap is too close to the bracket's tip or runs where the hook's lip lies, the gap above the strip is too small for the lip, the lip reaches the bend of the L, or the bolts have the wrong length. When rendering it echoes the lengths of the straps and the safety strap, the subwoofer's height above the floor and how much of the web the jaws grip.
- Set `view = "assembly"` to preview everything in place, with the left desk leg, desktop, rail and bracket; set `desk_top = 1080` for the standing height and `jaw_style = "hook"` for the hook jaw

**Hardware:** two M5 × 25 mm bolts with washers and two M5 nuts, two Velcro straps up to 38 mm wide, about 80 cm and 50 cm long (the lengths are echoed when rendering), two rings as wide as the strap, a short Velcro strap for the safety loop (20 mm wide, at most 2 mm thick, about 30 cm), 1 mm solid rubber (on both jaws), 2 mm felt (under the deck).

**Printing:** PETG, no supports, with the same settings as the PC holder's arms and caps. The fixed jaw stands upright, so the subwoofer's weight pulls across its layers, and these settings make the jaw almost solid. In Bambu Studio they are in the **Prepare** tab, right-hand panel, **Process** (switch on **Advanced** if a setting is hidden):

| Setting | Value | Where in Bambu Studio |
|---|---|---|
| Filament | PETG | Filament list, left panel |
| Layer height | 0.2 mm | Process → Quality |
| Wall loops | 5 | Process → Strength → Walls |
| Top shell layers | 5 | Process → Strength → Top/bottom shells |
| Bottom shell layers | 5 | Process → Strength → Top/bottom shells |
| Sparse infill density | 40 % | Process → Strength → Sparse infill |
| Sparse infill pattern | Gyroid | Process → Strength → Sparse infill |
| Enable support | off | Process → Support |

Keep the print orientation of the exported parts: the hanger flat on its deck with the fixed jaw standing up, the loose jaw flat on the face that touches the web, nut pockets up (press the nuts in after printing). The safety tunnel's roof prints as a short bridge with the default bridge settings. Both parts fit on one plate; on a smooth PEI plate, put glue stick under the deck so the PETG does not stick too hard. `view = "print"` shows both parts (221 × 207 mm); `"hanger"` or `"jaw"` exports one part.

**Hook jaw:** `view = "jaw_hook"` exports it standing on its rear end (33 × 54 mm on the plate, 55 mm tall), so the hook's profile lies flat and the layers run along the lip; the nut pockets then point sideways with a corner up and print without support. Use the same PETG settings. Print `view = "hook_test"` first: a 10 mm slice of the hook's top (33 × 20 mm, a few minutes). Push it onto the flat strip from the inside until its face touches the web: the lip must slide into the gap above the strip without force, and the hook must not touch the strip's edge before the face reaches the web. If the lip is too tight or too loose, set `strip_gap` to the real gap; if there is room below the strip, raise `arm_up`; if the hook hits the edge first or the face stays off the web, change `flange_w`. Then print the test again. The first test (lip 1.7 mm) showed at least 1 mm more room above the lip. The second test fitted at the top, but showed 1 mm of room below the strip and the face 2 mm off the web with the hook on the strip's edge. The third test, with the current values, fits, with room for the rubber on the face.

**Bambu Studio project:** [`3mf/flexispot-subwoofer-holder.3mf`](3mf/flexispot-subwoofer-holder.3mf) has the hanger, the plain loose jaw and the hook jaw in print orientation, one per plate (print one of the two jaws), with the PC holder's settings (50 % infill). It is set up for a Bambu Lab X2D with a 0.4 mm nozzle and Bambu PETG Basic; for another printer, pick yours in the **Prepare** tab and keep the changed process settings when Bambu Studio asks. Not test-printed yet.

**Mounting** (the [guide](https://barokai.github.io/open-scad-models/docs/flexispot-subwoofer-cradle.html) has the sketches):

1. Press the nuts into the pockets of the loose jaw. Stick rubber onto the inner faces of both jaws, above the ledge, and felt under the deck.
2. Put the bolts through the fixed jaw and the loose jaw and turn them a few turns into the nuts, leaving the jaws far enough apart for the web and the rubber.
3. Lift the hanger from below so the web of the left leg's L bracket slides between the jaws, the fixed jaw on the outside, the bolts just below the web's lower edge and the strap bars about 190 mm behind the column centre (the middle of the subwoofer). Tighten the bolts evenly until the loose jaw sits on the ledge.
4. Thread the short Velcro strap through the tunnel behind the jaws, round the bracket and between its flat strip and the desktop, and close it so it is just slack.
5. Pull down on the hanger with about 10 kg before the subwoofer goes in.
6. Thread the two rings onto the end of the back strap and stick about 5 cm back onto itself. Hook the other end round the bar on the jack side and the front strap round the bar on the fabric side.
7. Hold the subwoofer up against the deck, fabric front to the left and jacks to the middle of the desk, and rest it on a box so its top presses against the felt. Run the back strap down the jack side, under the subwoofer and up the front; thread the front strap through both rings, back over the first and through the second, pull the tail up hard and press it on.
8. Push down on the front edge of the subwoofer: the deck must stay level. Lower and raise the desk once and check the cables.

**Possible changes** (not done yet):

- **Subwoofer upside down**, feet up and fabric front still to the left. The driver would then face the open back of the desk instead of the column, and the jack panel would move to the front end, next to the column, where the cables can run down the leg. Same hanger and straps; the feet must stay clear of the deck in the middle of the bottom.
- **Hook jaw:** now in the model (see above); the third fit test fits, the full jaw is not printed yet.

## Usage

1. Install [OpenSCAD](https://openscad.org/downloads.html), or use the [OpenSCAD2 online editor](https://ochafik.com/openscad2) to run these files directly in the browser without installing anything.
2. Open a `.scad` file and adjust the parameters near the top as needed.
3. Render (F6) and export to STL for slicing/printing.
