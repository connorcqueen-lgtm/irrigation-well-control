# Well Killer — well-side receiver mounting, R2

## Files
- Well_Killer_Well_Mounting_Plate_R2.stl — final 176 × 210 × 4 mm plate.
- Well_Killer_Well_Fit_Check_R2.stl — identical hole layout, 1 mm thick, for checking fit BEFORE printing final version.
- Well_Killer_LoRa_Antenna_Bracket_R2.stl — 38 × 28 × 30 mm separate reinforced SMA bulkhead L-bracket.
- Well_Killer_Well_Mounting_R2.scad — editable OpenSCAD source; choose part = "plate", "fit", or "antenna".
- Well_Killer_Mounting_Layout_R2.png — assembly placement reference (not a print template).

## Case and board fit
The existing BERMAD enclosure is marked GEWISS GW 44 208, IP56. GEWISS specifies 240 × 190 × 90 mm nominal interior dimensions. Its optional factory backplate GW44616 is 230 × 170 mm according to the drawing. This printed plate is intentionally shorter, and slightly wider than that factory metal plate, so it fits a 220 × 220 mm printer and offers enough room for the old PCB screw bosses. Fit at the bottom of the enclosure is not guaranteed. The enclosure's published 194 × 140 wall-fixing dimension is NOT assumed to be the interior PCB boss spacing.

Case openings are 12 × 20 mm, centered on a provisional 154 × 60 mm pattern, derived from the old PCB photos rather than direct measurements. Original board and/or case ribs may interfere. Use the original existing internal screw bosses if the holes line up and use suitable large washers (e.g. 18–20 mm outer diameter if they fit, with the correct screw bore). Do not assume the slot locations correspond to exterior wall-fixing holes or drill blindly through the case. If necessary, measure the inside boss spacing and adjust case_pitch_x, case_pitch_y and plate_w in the SCAD file. A washer must safely bridge its slot and have solid support around it.

## Component locations
With the long direction vertical and +Y toward antenna end:
- Upper left: 4-channel relay (reference board 73 × 50 mm, 67 × 44.5 mm hole pitch; matching-style listing, not verified actual clone).
- Upper right: Nano I/O shield (approximately 57 × 54 mm, estimated 49 × 45 mm pitch). 
- Lower left: buck converter (approximately 69 × 39 mm, estimated 61 × 32 mm pitch).
- Lower right: optocoupler (approximately 40 × 16 mm, estimated 32 × 9 mm four-hole pitch; alternate lower pair for centerline holes; extra strap slots).
- Center left: raw LoRa radio board — secure with nonconductive ties around the board edges and insulating support/clearance; avoid components, pins and SMA solder joint. Do not tie over bare contacts.
- Center right: separate antenna bracket mounting points, plus room for wiring.

The component dimensions and unverified hole spacings are starting points, not measurements of Connor's boards. Large rounded windows and slots provide adjustment. Check each actual board over the 1 mm fit-check print before installing. Do not force mounting screws through a PCB or enlarge PCB mounting holes. Use suitable insulating spacers (approximately 6–8 mm or more if solder tails require) and nylon hardware or appropriate insulated mounting hardware. Confirm all clearances, including nuts under plate, original ribs, terminals, and closed lid. Secure wires against vibration.

## Antenna
Bracket hole is 6.6 mm for a compatible threaded SMA female bulkhead body and mounting nut. The bracket mounts to the plate with two M3 screws and wide washers; it provides a supported position for a bulkhead connector, not a guarantee of alignment with the old case antenna hole. Do not sandwich plastic washers or a bracket between RF mating surfaces. The LR32's board-mounted connector may not have enough thread length for a bracket; the recommended arrangement is a short compatible SMA male-to-female bulkhead pigtail (verify SMA versus RP-SMA and connector gender). Use the existing case antenna opening for an external antenna with proper sealing and strain relief. If the connector can securely fasten to the case wall itself, the separate bracket may not be necessary. Bracket can also be used on a bench for prototype testing.

## Printing
Print flat at 100% / millimeters, not scaled. Fit-check first. PETG is a practical prototype material; use about 4 walls and 25–40% infill for final plate, and 4–5 walls on bracket. Select material for the highest expected enclosed temperature; do not mount near engine exhaust or hot engine surfaces. The fit-check is not a service-grade board. The bracket prints base-down; the horizontal bore may need a little cleanup. Verify mechanical fit on the bench and validate the independent original safety shutdown system before field deployment. A printed enclosure modification is not certified IP56.

## Sources
- GEWISS enclosure GW44208: https://www.gewiss.com/ww/en/products/product.1000002.1000088.GW44208
- GEWISS factory metal backplate GW44616: https://www.gewiss.com/ww/en/products/product.1000002.1000088.GW44616
- Matching-type relay dimensions: https://evakw.com/products/a1220
- Similar Nano I/O shield: https://elecrow.com/wiki/io-shield-for-arduino-nano.html
- Similar buck converter: https://www.icstation.com/mobile/adjustable-step-down-buck-converter-power-supply-module-with-voltmeter-p-10528.html
- Similar single-channel optocoupler: https://www.hestore.eu/en/prod_10051922.html
