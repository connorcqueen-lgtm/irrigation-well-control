// Well Killer / BERMAD-Gewiss GW44208 receiver retrofit
// Dimensions in mm; revision R3, 2026-12-28.
// Render/export one part at a time: "plate", "fit", or "antenna".
part = "plate";
$fn = 64;
plate_w = 176;
plate_h = 210;
plate_t = 4;
corner_r = 4;

// Plate coordinate origin is center; +Y = antenna end of enclosure.
// Existing BERMAD PCB bosses: approximate positions derived from photos.
// Actual internal fastener centers still require a dry fit.
case_pitch_x = 154;
case_pitch_y = 60;
case_window_x = 12;
case_window_y = 20;

// Relay: matching DC+/DC- board lists 67 x 44.5 mm mounting pitch.
// Updated using the R2 physical fit check; still provisional until dry-fit.
relay_xy = [-35,68]; // +3 mm toward the right edge of every original slot
relay_pitch = [67,44.5];
shield_xy = [42,68];
shield_pitch = [49,45]; // R2 nominal reference
shield_left_shift = 2.3; // center moves outward on left edge
shield_right_bottom_shift = 2.3; // moves inward/up at lower right
buck_xy = [-34.825,-68]; // keep original left column; move right column +6.35 mm
buck_pitch = [67.35,38.35]; // 1/4 inch added to both pitches
opto_xy = [42,-65];
// Optocoupler: broader compact adjustable grid; exact pitch not yet measured.
opto_slot_x = 11;
opto_row_pitch = 5.5;

// Rounded rectangle (2D), centered.
module rounded(w,h,r) {
    hull() for(x=[-w/2+r,w/2-r]) for(y=[-h/2+r,h/2-r])
        translate([x,y]) circle(r=r);
}

module capsule(len,diam) { rounded(len,diam,diam/2); }

module corner_windows(c,p,w,h,r) {
    for(sx=[-1,1],sy=[-1,1])
        translate([c[0]+sx*p[0]/2,c[1]+sy*p[1]/2])
            rounded(w,h,r);
}

// Antenna bracket base mounting: two 3.6 mm slots at x +/-12 from its center.
// Slot direction runs front-to-back so bracket can be positioned.
module antenna_base_holes() {
    for(x=[-12,12]) translate([x,0])
        rotate(90) capsule(10,3.6);
}

module pattern() {
    // OEM screw bosses; oversized openings require wide washers.
    corner_windows([0,0],[case_pitch_x,case_pitch_y],
                   case_window_x,case_window_y,2.5);
    // Relay: round clearance holes, near the right ends of the R2 slots.
    for(sx=[-1,1],sy=[-1,1])
        translate([relay_xy[0]+sx*relay_pitch[0]/2,relay_xy[1]+sy*relay_pitch[1]/2])
            circle(d=3.4);

    // Shield: the two left holes fit at the outer vertical ends of R2 slots.
    // Maintain slight lateral adjustment and allow ~1 mm vertical tolerance.
    for(sy=[-1,1])
        translate([shield_xy[0]-shield_pitch[0]/2,shield_xy[1]+sy*(shield_pitch[1]/2+shield_left_shift)])
            capsule(7,4.6);
    // Lower right hole aligns near upper edge of the R2 lower-right slot.
    translate([shield_xy[0]+shield_pitch[0]/2,shield_xy[1]-shield_pitch[1]/2+shield_right_bottom_shift])
        rounded(12,7,2);
    // Upper right not yet located: retain generous adjustment on that side.
    translate([shield_xy[0]+shield_pitch[0]/2,shield_xy[1]+shield_pitch[1]/2])
        rounded(12,12,2);

    // Buck: pitch expanded by 6.35 mm horizontally and vertically.
    corner_windows(buck_xy,buck_pitch,12,8,2);

    // Compact, adjustable optocoupler mounting zone: two slots in each of
    // three rows. Works for many two-hole and some four-hole small boards.
    // Not a verified fit for the actual board; check before final print.
    for(sx=[-1,1],row=[-1,0,1])
        translate([opto_xy[0]+sx*opto_slot_x,opto_xy[1]+row*opto_row_pitch])
            capsule(18,4);
    // Nonconductive tie slots as fallback, on either side of board zone.
    for(x=[-10,10],sy=[-1,1])
        translate([opto_xy[0]+x,opto_xy[1]+sy*15])
            capsule(9,3.6);

    // LoRa board area (flat, insulated, with nonconductive ties).
    // Two pairs on either side of a 36 x 18 mm board, plus routing margin.
    for(x=[-49,-23],y=[-13,13])
        translate([x,y]) capsule(10,3.6);

    // Antenna bracket location (center-right), or spare mounting points.
    translate([40,0]) antenna_base_holes();

    // Cable-tie routing; keep terminals and case fasteners accessible.
    for(x=[-43,-16,16,43]) for(y=[-96,98])
        translate([x,y]) capsule(9,3.4);
    for(x=[-14,14]) for(y=[-31,32])
        translate([x,y]) rotate(90) capsule(10,3.4);
}

module base_plate(t) {
    linear_extrude(height=t)
        difference() {
            rounded(plate_w,plate_h,corner_r);
            pattern();
        }
}

// Separate L bracket for a threaded SMA female bulkhead connector.
// Base mounts to plate; antenna axis is parallel to plate.
// Fixed 6.6 mm nominal opening, not designed to trap RF mating threads.
bracket_w = 38;
bracket_d = 28;
bracket_h = 30;
bracket_base_t = 4;
flange_t = 4;
sma_hole_d = 6.6;
sma_axis_z = 18;

module gusset(x) {
    // Triangle in Y-Z plane; no supports needed apart from the SMA bore.
    hull() {
        translate([x-1.8,2,3.5]) cube([3.6,23,0.6]);
        translate([x-1.8,bracket_d/2-flange_t/2-1,3.5]) cube([3.6,1.6,bracket_h-3.5]);
    }
}

module antenna_bracket() {
    // y=+14 is back of flange. The gussets are outside the wrench area.
    difference() {
        union() {
            linear_extrude(height=bracket_base_t) rounded(bracket_w,bracket_d,2.5);
            translate([-bracket_w/2,bracket_d/2-flange_t,0])
                cube([bracket_w,flange_t,bracket_h]);
            // Gussets (separate triangles modeled in local translated frame).
            for(x=[-16,16])
                hull(){
                    translate([x-1.5,-11,3.5]) cube([3,22,0.7]);
                    translate([x-1.5,10.5,3.5]) cube([3,1.5,bracket_h-5]);
                }
        }
        translate([0,0,-0.5]) linear_extrude(height=bracket_base_t+1) antenna_base_holes();
        translate([0,bracket_d/2+0.5,sma_axis_z]) rotate([90,0,0])
            cylinder(h=flange_t+1,d=sma_hole_d);
    }
}

if (part == "plate") base_plate(plate_t);
else if (part == "fit") base_plate(1);
else if (part == "antenna") antenna_bracket();
