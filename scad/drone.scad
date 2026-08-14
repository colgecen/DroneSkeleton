// F450 + 1050 pervane kafesi (135° kubbe) - Ana montaj
include <config.scad>
include <f450_frame.scad>
include <f450_arms.scad>
include <landing_gear.scad>
include <prop_cage.scad>

// kafes ust seviyesi (motor yuvasi ustunden itibaren)
cage_top_z = cage_ring_spacing + cage_ring_r;

module spacers() {
    for (a = [45:90:360]) rotate(a) translate([13.5, 13.5, 0])
        difference() {
            cylinder(r = spacer_radius, h = spacer_height, center = true);
            cylinder(r = spacer_hole_r, h = spacer_height + 1, center = true);
        }
}

module arm_clamps() {
    // kol koklerini plakalar arasinda dolduran baglanti direkleri
    for (a = [f450_arm_angle:90:360]) rotate(a) translate([arm_mount_r, 0, 0])
        difference() {
            cylinder(r = 6, h = spacer_height, center = true);
            cylinder(r = motor_hole_r, h = spacer_height + 1, center = true);
        }
}

module camera_mount() {
    // alt plakanin altina basit kamera/aksesuar platformu
    translate([0, 0, -spacer_height / 2 - plate_thickness - 6])
        cube([35, 20, 10], center = true);
}

module props() {
    if (show_props) color("gray", 0.6)
        for (a = [f450_arm_angle:90:360]) rotate(a)
            translate([f450_motor_distance / 2, 0,
                       arm_thick_end + motor_mount_h + prop_lift])
                cylinder(r = prop_diameter / 2, h = 1.2, center = true);
}

module f450_drone() {
    frame_plates();
    spacers();
    arm_clamps();
    f450_arms();
    landing_gear();
    for (a = [f450_arm_angle:90:360]) rotate(a)
        translate([f450_motor_distance / 2, 0,
                   arm_thick_end + motor_mount_h])
            prop_cage();
    camera_mount();
    props();
}

f450_drone();
