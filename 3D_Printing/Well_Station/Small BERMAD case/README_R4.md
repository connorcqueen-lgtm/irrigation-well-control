# Well Killer — Small Enclosure R4
## Purpose
New compact plate for the salvaged Schneider/Bermad receiver enclosure marked ENN1766AS. The marking was reported by Connor; a matching verified manufacturer drawing was not located. Use the owner's dimensions as the design baseline, not the larger Gewiss GW44208 case.

## Dimensions (mm)
| Feature | User measurement | Design |
|--|--:|--:|
| Maximum width | 110 | 104 |
| Maximum length | 181 | 174 |
| Wide center length | 140 | 134 |
| Narrow end width | 70 | 64 |
| Thickness | — | 4 (fit-check 1) |

This outline assumes the measured curved width and height represent the clear narrow-end width and clear straight midsection. Actual floor/wall taper and boss geometry require a test fit.

## Mounts
- Relay: round 3.4 mm holes at the successful 67 x 44.5 pitch, rotated 90°.
- Buck: rotated 90°; 67.35 x 38.35 mm screw pitch based on user's 1/4-inch spacing correction. Short adjustment windows remain.
- Nano shield: left side 49.6 mm height pitch; right side 27 mm pitch based on the 1 to 1-1/8 inch report. Right holes vertically aligned with small adjustment.
- Optocoupler: two diagonal slots, estimated 10 mm horizontal and vertical spacing from the photo, board rotated to horizontal. Exact pitch is unverified.
- LoRa: nonconductive straps with insulated support; short coax to existing antenna opening recommended.
- Optional 30 x 15 x 23 mm SMA bracket (6.6 mm bore) mounts at antenna end; use a compatible threaded bulkhead connector. If the enclosure wall already supports the antenna, the bracket may be unnecessary.
- Existing case: two wide side windows nominal centers x=-31.5 and +38.5 mm at y=0; optional two long center-line windows near y=+63 and -58. These are photo-based estimates only. Use original boss fasteners and wide washers and confirm that screws do not interfere with mounted PCB undersides. Do not drill blindly through the enclosure.

## Fit test
1. Print WK_Small_Fit_R4.stl at 100% / mm, 1 mm thick.
2. Place flat at the intended mounting level and check that the stepped ends clear the molded corners. Verify two or more existing bosses as appropriate; avoid forcing the case.
3. Place all boards and confirm screws, wire terminal access, connector bend radius, antenna feedthrough, standoff height, and lid clearance. The layout is deliberately compact; it is not a proven wired assembly. Do not force tight wire bends or trap wires. If routing or heat clearance is insufficient, use the larger enclosure or a separately designed tier after checking available depth.
4. Once verified, print the 4 mm version, mount boards with suitable insulating spacers, and secure wiring for vibration. PETG is a prototype choice; select material for actual operating temperature. Avoid hot engine areas. Maintain the independent original Murphy safety system; validate shutdown and feedback before field use.

## Files
- WK_Small_Fit_R4.stl — 1 mm test plate.
- WK_Small_Plate_R4.stl — 4 mm plate.
- WK_Small_Antenna_R4.stl — optional compact bracket.
- WK_Small_Case_R4.scad — editable CAD.
- WK_Small_Layout_R4.png — illustrative placement drawing, not actual scale.
