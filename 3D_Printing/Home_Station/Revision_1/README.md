# Well Killer — Home Station Housing, Revision 1
Designed for Connor Queen's Arduino Nano / LoRa irrigation well controller.
Units: millimeters. This is a mechanical prototype; it is not an automotive-rated or weatherproof enclosure.

## What to print
All STLs are exported in millimeters with their intended print face at Z=0. Import at 100% scale.

| File | Purpose | Size (mm) |
|---|---|---|
| 00_Screen_Fit_Test.stl | Quick bezel and mounting-hole check; discard after fitting | 112 × 62 × 3 |
| 01_Screen_Housing.stl | Main enclosure / integral front bezel | 130 × 88 × 56 |
| 02_Rear_Cover.stl | Removable lid with slotted mounting bays and 4 mm insulating supports | 130 × 88 × 7.2 |
| 03_Cup_Base_65-78mm.stl | First-choice tapered base: 65 mm at bottom / 78 mm at top | 90 × 90 × 94.4 |
| 04_Cup_Base_61-73mm.stl | Alternative narrower cup holder base | 90 × 90 × 94.4 |
| 05_Cup_Base_70-82mm.stl | Alternative wider cup holder base | 90 × 90 × 94.4 |

Print the fit test, main housing, rear cover and **one** cup base. The other base sizes are optional alternatives. The cup insert portion extends 65 mm down from the shoulder; all versions use the same 90 mm maximum shoulder and attachment position. The screen tilts 20 degrees back from vertical (toward the rear of the enclosure). The housing and lid together are about 59.2 mm deep.

## Suggested slicer settings — FlashForge Adventurer 5M
- Use a PETG profile suited to the filament, 0.4 mm nozzle, 0.20 mm layer height.
- 4 walls; 5 top and bottom layers; 20–25% infill for the enclosure; 25–35% for the cup base, especially if the top is loaded.
- Keep the bezel face down and the rear opening up; rear cover flat outside-face down with the rails facing up; base upright with its bottom on the build plate. All parts fit individually within a 220 × 220 × 220 mm build area.
- Start without supports. Inspect the preview of the side antenna hole, lower attachment holes, and flared cup shoulder; add localized supports if your slicer/filament needs them. Do not fill the case cavity with supports.
- Use a brim if adhesion or the taller base is a problem. Avoid excessive elephant-foot compensation or scaling the whole part to adjust fit.
- PLA is acceptable for a brief indoor fit check only. PETG is the recommended first functional prototype; do not assume it is safe in a hot parked vehicle. For a later heat-resistant iteration, select an appropriate material and printer setup (e.g. ASA only with suitable enclosure and ventilation). Follow manufacturer guidance.

## Fasteners (suggested starting lengths, check actual clearance)
- Screen: 4 × M3 machine screws, approximately 10–12 mm long, flat nylon washers and M3 nuts. Choose length to suit the actual PCB and optional spacers. Do not clamp the glass.
- Lid: 4 × M3 × 8–10 mm thread-forming screws suitable for plastic, or tap the pilot holes and use suitable M3 machine screws. Pilot diameter is 2.7 mm; cover clearance diameter is 3.4 mm.
- Base: 2 × M4 × 12–14 mm screws, washers, and 2 compatible M4 heat-set inserts. The preset insert bore is 5.2 mm diameter × 9 mm deep. Choose inserts with a matching recommended bore and appropriate length, or adjust the CAD before printing. Do not drive an oversized insert into the plastic. Check screw length so it doesn't bottom out.
- Board mount: small nonconductive standoffs, M3 hardware with washers/nuts if the holes align, or nylon cable ties through the adjustable slots. Insulate exposed screw heads / joints and secure the PCB against vibration.
- Optional: thin non-slip silicone/rubber strips for the cup taper, cable grommets and strain relief; SMA bulkhead/pigtail sized to the actual radio connector.

## Assembly
1. With no electronics powered, print the fit test. Hold the Nextion NX4832K035 behind the test bezel and check that the active touchscreen is unobstructed, the bezel clears the screen glass, and the four holes line up. The four holes are spaced 94.10 × 48.54 mm center-to-center. The opening is 86.7 × 52.5 mm, centered as the R1 starting point. Stop if the fit puts pressure on the glass; adjust the CAD opening/offset or use suitable nonconductive spacers, then check again.
2. Print the main housing and rear cover. Set the screen into the housing from the rear and fasten through the four front holes. Use washers and light finger pressure; do not let hardware short the board or contact components. The display may sit slightly proud or recessed depending on its actual glass/PCB stack. Verify screen touch response.
3. Fit the Nano expansion shield in the wider rear-cover mounting bay, and the LoRa board/adapter in the narrower bay. The slots accommodate multiple screw positions or ties; they are not an exact bolt pattern. If mounting on the inside of the lid, the raised rails face inward. Ensure no rail or fastener loads a solder joint; use suitable nonconductive spacers if needed. Route wires with enough slack to remove the lid. The case assumes a separate/regulator-fed 5 V supply; space for a large power bank or buck converter is not guaranteed.
4. Route power and USB through either side cable notch, using strain relief so plugs do not pull on the boards. Fit an appropriate SMA bulkhead/pigtail through the 6.7 mm top pilot if needed, or use a side opening and grommet for your existing antenna lead. Confirm your radio's antenna is connected before transmitting and keep the radiating antenna outside the housing.
5. Test the tapered insert in a parked vehicle with no electronics mounted. Do not force it into the cup holder. Ensure the shoulder clears nearby trim. If loose, use the larger version or thin removable silicone/rubber pads; if tight, choose the smaller one. Do not rely on friction alone to restrain the assembly in a moving vehicle.
6. With the base separate from the electronics, fit the two M4 inserts into its angled top using the insert maker's method. Once cooled, attach the housing by inserting the M4 screws with washers through the two reinforced bottom holes from inside the housing. Keep screw ends and metal hardware clear of electronics. The cover must be removed to access these screws.
7. Fit the rear cover, run the original bench-test routine, and verify shutdown confirmation and feedback are not confused with actual engine state. Check the board and cable security by gently moving the unpowered assembled case. Use the original local/manual shutdown system as an independent safeguard.

## Editable CAD
Open Well_Killer_Housing_R1.scad in OpenSCAD. At the top, set 'part' to body, cover, base, base_small, base_large, or screen_test. Choose assembly for a combined preview, not a print part. Render (F6), then File > Export > Export as STL. Changes are in mm; export corresponding parts together if changing the case or attachment dimensions.

Useful adjustments:
- cup_bottom, cup_top, cup_height: fit your actual cup holder.
- tilt: viewing angle; this changes the base wedge and attachment direction.
- screen_w, screen_h, screen_offset_x, screen_offset_y: bezel aperture.
- screen_hole_x, screen_hole_y: half the screen mounting hole spacing.
- case_w, case_h, case_d: interior envelope; check slot/boss locations if resizing.
- insert_bore, insert_depth: actual M4 heat-set insert dimensions.
- antenna_hole_d: actual bulkhead connector diameter.

## Reference dimensions and known limits
- NEXTION NX4832K035 rev 2.0 mechanical drawing: overall 100.50 × 54.94 mm, active LCD 73.44 × 48.96 mm, PCB mounting hole spacing 94.10 × 48.54 mm, four Ø3.20 mm mounting holes. R1 allows clearance and relies on the physical test piece for bezel alignment.
  https://cdn.nextion.tech/wp-content/uploads/2022/03/NX4832K035_dimension.pdf
- A comparable Nano I/O shield lists 58 × 54 mm: https://robodo.in/products/nano-i-o-expansion-sensor-shield-for-arduino
  The exact HiLetgo shield's screw centers and installed height remain unmeasured. Verify installed wiring clearance.
- DX-LR32-900T22D manufacturer documentation: https://www.szdx-smart.com/m/zlxz/zwfa/zw1/632.html
  Radio module documentation lists 35.6 × 18 × 3.2 mm; the actual development adapter and connector package are not dimensionally verified.
- Cup holder sizing is an engineering estimate, not a universal automotive standard. The three inserts span 61–82 mm, with a fixed 65 mm insertion depth. Some vehicles require a different taper, depth or shoulder.
- FlashForge Adventurer 5M specification: https://www.flashforge.com/products/adventurer-5m-3d-printer

All six STL meshes were exported by OpenSCAD and checked for two triangles per undirected mesh edge and positive signed volume. This does not certify printed strength, tolerance, electronics clearance, or field performance. No physical print or vehicle fit testing has been performed. The preview contains simplified display geometry for illustration only and omits antenna/cables/fasteners. Keep the unit clear of airbags, steering, shifter, pedal area and other controls. This prototype is intended for bench and parked-vehicle evaluation; it is not crash tested. Keep it dry, remove it from extreme vehicle heat, and do not operate the touchscreen while driving.
