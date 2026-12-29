// Well Killer small ENN1766AS enclosure — R5 case fit revision, millimeters.
// Measured by user: opening 110 W x 181 L; straight middle 140 L,
// narrow end opening 70 W. Boss locations estimated from ruler photo.
// +Y antenna end; +X right looking into the enclosure.
part="plate";  // plate, fit, antenna
$fn=48;
width=104;
length=174;
middle_length=134;
end_width=64;
thickness=4;
relief=3;

// Measured/test-fit mount patterns from R2/R3:
relay_center=[-25.5,10.5];
relay_pitch=[67,44.5]; // before 90-degree rotation
buck_center=[26.5,10.5];
buck_pitch=[67.35,38.35]; // R2 pitch plus 1/4" each
shield_center=[0,-54.5];
shield_left_pitch=[49,49.6];
shield_right_y_lower=-20.2;
shield_right_pitch=27; // user: 1 to 1-1/8 inch
opto_center=[24,58];
opto_x_pitch=10;  // provisional photo-based diagonal estimate
opto_y_pitch=10;
lora_center=[-24,58];
antenna_center=[0,79];

module rr(w,h,r) {
    hull() for(x=[-w/2+r,w/2-r]) for(y=[-h/2+r,h/2-r])
        translate([x,y]) circle(r=r);
}
module slot(len,d,angle=0) {rotate(angle) rr(len,d,d/2);}
module corner_holes(p,d) {
    for(x=[-p[0]/2,p[0]/2],y=[-p[1]/2,p[1]/2])
        translate([x,y]) circle(d=d);
}
module corner_slots(p,w,h) {
    for(x=[-p[0]/2,p[0]/2],y=[-p[1]/2,p[1]/2])
        translate([x,y]) rr(w,h,min(w,h)/2);
}
module outline() {
    // Narrow ends and cutaway shoulders clear the corner screw towers.
    // Modest corner radii, conservative 3 mm per-side/3.5 mm per-end clearance.
    x=width/2; y=length/2; a=end_width/2; b=middle_length/2;
    offset(r=1.5) offset(delta=-1.5)
        polygon([[-a,-y],[a,-y],[a,-b-relief],[a+relief,-b],[x,-b],[x,b],
                 [a+relief,b],[a,b+relief],[a,y],[-a,y],
                 [-a,b+relief],[-a-relief,b],[-x,b],[-x,-b],[-a-relief,-b],[-a,-b-relief]]);
}
module antenna_mount_holes() {for(x=[-10,10]) translate([x,0]) slot(5.6,3.5);}
module holes() {
    // ENCLOSURE BOSSES: revised following R4 physical test.
    // Left center moved 3/8 inch (9.525 mm); window covers the
    // reported 1/4–1/2 inch shift and retains a 3.475 mm edge web.
    translate([-41.025,0]) rr(15,9,3);
    // Right case mount unchanged.
    translate([38.5,0]) rr(18,9,3);
    // End slots moved 1/8 inch (3.175 mm) left; Y and size unchanged.
    translate([0.325,63]) rr(7,23,3.5);
    translate([0.325,-58]) rr(7,25,3.5);

    // RELAY: rotate 90 degrees, round screw pattern verified on R2.
    translate(relay_center) rotate(90) corner_holes(relay_pitch,3.4);

    // BUCK: rotate 90 degrees, keep some clearance in uncertain fit.
    // Narrower transverse windows leave material near the plate edge.
    translate(buck_center) rotate(90) corner_slots(buck_pitch,10,6);

    // NANO shield: asymmetric, left holes spread outward; right pair short.
    translate(shield_center) {
        for(y=[-shield_left_pitch[1]/2,shield_left_pitch[1]/2])
            translate([-shield_left_pitch[0]/2,y]) slot(6,4.4);
        translate([shield_left_pitch[0]/2,shield_right_y_lower])
            rr(8,6,2);
        translate([shield_left_pitch[0]/2,shield_right_y_lower+shield_right_pitch])
            slot(10,4.4,90);
    }

    // OPTO: two diagonally spaced holes (rotated 90 deg from the photo).
    translate(opto_center) {
        translate([-opto_x_pitch/2,opto_y_pitch/2]) slot(6,3.4);
        translate([opto_x_pitch/2,-opto_y_pitch/2]) slot(6,3.4);
    }

    // LoRa horizontal near antenna end, four small nonconductive strap slots.
    // Slots biased toward neck so upper row does not cut into shoulder.
    for(x=[-27,-17],y=[47.5,68.5])
        translate([x,y]) slot(6,3.4);

    // Optional compact bracket mounts in narrow antenna neck.
    translate(antenna_center) antenna_mount_holes();
}
module plate(t) {linear_extrude(t) difference() {outline(); holes();}}

// OPTIONAL smaller L bracket for a separate threaded SMA bulkhead connector.
// Existing case hole may already fasten the antenna without a bracket.
// Direct PCB SMA joint should not support vibration from the antenna.
bw=30; bd=15; bh=23; bt=3.5; ft=3.5; bore=6.6;
module bracket() {
    difference() {
        union() {
            linear_extrude(bt) rr(bw,bd,1.5);
            translate([-bw/2,bd/2-ft,0]) cube([bw,ft,bh]);
            for (x=[-13,13]) hull() {
                translate([x-1,-5.8,bt-0.4]) cube([2,11,0.6]);
                translate([x-1,4.5,bt-0.4]) cube([2,1.4,bh-bt-0.6]);
            }
        }
        translate([0,0,-0.5]) linear_extrude(bt+1) antenna_mount_holes();
        translate([0,bd/2+1,15]) rotate([90,0,0])
            cylinder(h=ft+2,d=bore);
    }
}
if(part=="plate") plate(thickness);
else if(part=="fit") plate(1);
else if(part=="antenna") bracket();
