// WELL KILLER - home station / vehicle cup mount
// Connor Queen | Prototype R2 (screen fit revision) | Dimensions in mm
// In OpenSCAD select "part" below or use -D 'part="body"' on the CLI.
// Rear cover mounts boards with removable straps or M3 screws + washers.
// Model coordinates: the screen face is at Z=0, case back is at Z=case_d.
part = "assembly"; // [assembly,body,cover,base,base_small,base_large,screen_test]
$fn = 80;
eps = 0.06;

// Enclosure dimensions
case_w = 130;
case_h = 88;
case_d = 56;
wall = 3;
corner_r = 5;
cover_t = 3.2;
face_t = 3;

// Nextion NX4832K035, official mechanical drawing rev 2.0.
// PCB 100.50 x 54.94; mounting hole spacing 94.10 x 48.54.
// Actual touch panel fit must be checked using screen_test.
// Opening deliberately exposes more than the 73.44 x 48.96 active area.
// R2: R1 test print showed interference at upper/lower glass edges.
screen_w = 88.0;
screen_h = 56.0;
// Rear-side clearance pocket for the touch-panel flex. Preserve PCB screw pads.
screen_relief_w = 92.0;
screen_relief_h = 56.8;
screen_relief_depth = 1.6;
screen_pad_r = 3.3;
screen_offset_x = 0;
screen_offset_y = 0;
screen_hole_x = 94.10 / 2;
screen_hole_y = 48.54 / 2;
screen_screw_d = 3.4;

// Rear cover screw points; 2.7 pilot for M3 thread-forming screws.
// For machine screws use a suitable tap or adjust for chosen insert.
rear_x = case_w/2 - 7.5;
rear_y = case_h/2 - 7.5;
rear_pilot = 2.7;
rear_clear = 3.4;
boss_r = 5.2;

// Cup insert: choose taper by actual fit, not vehicle make.
cup_small_bottom = 61;
cup_small_top = 73;
cup_bottom = 65;
cup_top = 78;
cup_large_bottom = 70;
cup_large_top = 82;
cup_height = 65;
cup_lip_d = 90;
cup_lip_h = 7;
tilt = 20; // degrees backward from vertical
mount_x = 28;
mount_depth = case_d/2;
mount_clear = 4.5;
insert_bore = 5.2; // M4 heat-set insert pilot; adjust to insert manufacturer's spec
insert_depth = 9;
mount_plate_w = 77;
mount_plate_d = 46;
mount_mid_z = cup_height + cup_lip_h + 14;

// External SMA bulkhead pilot. Ream to suit actual antenna connector.
antenna_hole_d = 6.7;
// Entire bottom wall is clear for cup attachment. No mains voltage in this enclosure.

module rounded_rect(w,h,r) {
    hull() for(x=[-w/2+r,w/2-r]) for(y=[-h/2+r,h/2-r])
        translate([x,y]) circle(r=r);
}
module rounded_prism(w,h,r,d) {
    linear_extrude(height=d) rounded_rect(w,h,r);
}
module slot2d(length,width) {
    hull() for(x=[-(length-width)/2,(length-width)/2]) translate([x,0]) circle(d=width,$fn=32);
}
module slot_cut(x,y,length,width,angle=0,h=9) {
    translate([x,y,-eps]) rotate([0,0,angle]) linear_extrude(height=h+2*eps)
        slot2d(length,width);
}
module face_cuts(t) {
    translate([screen_offset_x,screen_offset_y,-eps])
        linear_extrude(height=t+2*eps) rounded_rect(screen_w,screen_h,0.8);
    // Relief is cut from the back side of the bezel (not through the front).
    // A symmetric recess accommodates sensor flex on either side. Keep solid
    // pads around the M3 mounting holes so screw load is carried by the PCB.
    difference() {
        translate([screen_offset_x,screen_offset_y,t-screen_relief_depth])
            linear_extrude(height=screen_relief_depth+eps)
                rounded_rect(screen_relief_w,screen_relief_h,1.0);
        for(x=[-screen_hole_x,screen_hole_x]) for(y=[-screen_hole_y,screen_hole_y])
            translate([x,y,t-screen_relief_depth-eps])
                cylinder(r=screen_pad_r,h=screen_relief_depth+3*eps,$fn=48);
    }
    for(x=[-screen_hole_x,screen_hole_x]) for(y=[-screen_hole_y,screen_hole_y])
        translate([x,y,-eps]) cylinder(d=screen_screw_d,h=t+2*eps,$fn=48);
}
module face_label() {
    // Engraved (screen face prints on bed). Mirror to read from outside.
    translate([0,-35,-eps]) mirror([1,0,0])
        linear_extrude(height=0.65) text("WELL KILLER",size=5.4,halign="center",valign="center",font="Liberation Sans:style=Bold");
}
module body() {
    difference() {
        union() {
            difference() {
                rounded_prism(case_w,case_h,corner_r,case_d);
                translate([0,0,face_t])
                    rounded_prism(case_w-2*wall,case_h-2*wall,max(1,corner_r-wall),case_d-face_t+eps);
            }
            // Four full-height bosses fuse into adjacent walls; rear cover pilots are blind.
            for(x=[-rear_x,rear_x]) for(y=[-rear_y,rear_y])
                translate([x,y,face_t-eps]) cylinder(r=boss_r,h=case_d-face_t+eps);
            // Beef up floor under the cup mount screw heads.
            for(x=[-mount_x,mount_x])
                translate([x-8,-case_h/2+wall-eps,mount_depth-9])
                    cube([16,3.5,18]);
        }
        face_cuts(face_t);
        face_label();
        // M3 pilot holes for rear lid, open from back.
        for(x=[-rear_x,rear_x]) for(y=[-rear_y,rear_y])
            translate([x,y,case_d-12]) cylinder(d=rear_pilot,h=12+eps,$fn=48);
        // Two M4 through holes at lower wall, matching the inclined cup mount.
        for(x=[-mount_x,mount_x])
            translate([x,-case_h/2-eps,mount_depth])
                rotate([-90,0,0]) cylinder(d=mount_clear,h=wall+4+2*eps,$fn=48);
        // Antenna port on top. Fits small SMA bulkhead/pigtail; use washer.
        translate([44,case_h/2+eps,case_d-16])
            rotate([90,0,0]) cylinder(d=antenna_hole_d,h=wall+2*eps,$fn=48);
        // Open-ended side notches for power/USB leads. No enclosed bridge.
        for(side=[-1,1])
            translate([side*(case_w/2-wall/2)-4,-9,case_d-13])
                cube([8,18,14]);
    }
}
module cover() {
    difference() {
        union() {
            rounded_prism(case_w,case_h,corner_r,cover_t);
            // Raised board support rails: electrically insulating clearance for solder joints.
            for(x=[-52,-5,25,51])
                translate([x-2,-29,cover_t-eps]) cube([4,58,4+eps]);
        }
        for(x=[-rear_x,rear_x]) for(y=[-rear_y,rear_y])
            translate([x,y,-eps]) cylinder(d=rear_clear,h=cover_t+2*eps,$fn=48);
        // Nano shield bay, approx 62 x 65: two selectable slotted strap/screw rows.
        for(x=[-43,-14]) for(y=[-25,25])
            slot_cut(x,y,18,3.6,0,cover_t+5);
        // Extra selectable slots for different Nano shield/board footprints.
        for(x=[-43,-14]) for(y=[-15,15])
            slot_cut(x,y,18,3.6,0,cover_t+5);
        // LoRa adapter bay, approx 37 x 65. Zip-tie or adjustable screw mounting.
        for(y=[-25,25,-13,13])
            slot_cut(38,y,19,3.6,0,cover_t+5);
        // Modest louvers: keep away from corner screw bosses.
        for(y=[-35,35]) for(x=[-27,4,34])
            slot_cut(x,y,23,3,0,cover_t+1);
        // Cable passage also on lid; cable tie/strain relief via neighboring slots.
        slot_cut(0,-38,14,5,0,cover_t+1);
    }
}
module mount_wedge() {
    // Rectangular wedge with a top plane tilted along Y, aligned to case floor.
    y0 = -mount_plate_d/2;
    y1 = mount_plate_d/2;
    x0 = -mount_plate_w/2;
    x1 = mount_plate_w/2;
    z0 = cup_height+cup_lip_h-eps;
    zfront = mount_mid_z - y0*tan(tilt);
    zback = mount_mid_z - y1*tan(tilt);
    polyhedron(points=[
        [x0,y0,z0],[x1,y0,z0],[x1,y1,z0],[x0,y1,z0],
        [x0,y0,zfront],[x1,y0,zfront],[x1,y1,zback],[x0,y1,zback]],
        faces=[[0,1,2,3],[4,7,6,5],[0,4,5,1],[1,5,6,2],[2,6,7,3],[3,7,4,0]],convexity=5);
}
module base(d1=cup_bottom,d2=cup_top) {
    difference() {
        union() {
            // Small bottom chamfer to ease insertion.
            cylinder(h=1.4,d1=d1-2,d2=d1+1.4*(d2-d1)/cup_height);
            translate([0,0,1.4-eps])
                cylinder(h=cup_height-1.4+eps,d1=d1+1.4*(d2-d1)/cup_height,d2=d2);
            // Flared shoulder: sloped support, no sharp unsupported flange.
            translate([0,0,cup_height-eps])
                cylinder(h=cup_lip_h+eps,d1=d2,d2=cup_lip_d);
            mount_wedge();
        }
        // Two blind insert bores perpendicular to the angled upper surface.
        for(x=[-mount_x,mount_x])
            translate([x,0,mount_mid_z]) rotate([-tilt,0,0])
                translate([0,0,-insert_depth])
                    cylinder(h=insert_depth+eps,d=insert_bore,$fn=48);
    }
}
module screen_test() {
    difference() {
        rounded_prism(112,62,3,face_t);
        face_cuts(face_t);
    }
}
module in_vehicle() {
    // Local case X stays X; local Y (screen up) becomes rear/up;
    // local Z (case depth) becomes rear/down. Rotation maps Y to +Z.
    translate([0, -mount_depth*cos(tilt)+case_h/2*sin(tilt),
                  mount_mid_z+mount_depth*sin(tilt)+case_h/2*cos(tilt)])
        rotate([90-tilt,0,0]) {
            // Need local +Z rear, so reflect local Z in the rotated frame.
            mirror([0,0,1]) {
                color([0.16,0.20,0.24]) body();
                color([0.22,0.26,0.30]) translate([0,0,case_d+cover_t]) mirror([0,0,1]) cover();
                // A simplified screen shown only in the visualization, never exported as a part.
                color([0.055,0.10,0.12]) translate([screen_offset_x,screen_offset_y,0.8])
                    rounded_prism(screen_w-1,screen_h-1,1,2.2);
                color([0.11,0.30,0.35]) translate([0,0,0.65])
                    rounded_prism(73.44,48.96,0.7,0.15);
            }
        }
}
if(part=="body") body();
else if(part=="cover") cover();
else if(part=="base") base();
else if(part=="base_small") base(cup_small_bottom,cup_small_top);
else if(part=="base_large") base(cup_large_bottom,cup_large_top);
else if(part=="screen_test") screen_test();
else {
    color([0.20,0.24,0.28]) base();
    in_vehicle();
}
