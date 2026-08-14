// F450 merkez plakalari (ust + alt) - DJI F450 standart referansi
// 50mm kare plaka, 1.5mm kalinlik, M3 kolonlar ve 16x19 motor deseni.
include <config.scad>

module plate_2d() {
    offset(r = 3) square([plate_width - 6, plate_width - 6], center = true);
}

module plate_holes() {
    // kol baglanti delikleri (45 derece desen)
    for (a = [45:90:360]) rotate(a) translate([arm_mount_r, 0])
        circle(r = motor_hole_r);
    // ara kolon delikleri (13.5mm capraz aralik)
    for (a = [45:90:360]) rotate(a) translate([13.5, 13.5])
        circle(r = spacer_hole_r);
    // merkez aksesuar deseni (kamera/GPS)
    for (a = [0:60:360]) rotate(a) translate([10, 0])
        circle(r = 1.5);
}

module center_plate_top() {
    translate([0, 0, spacer_height / 2])
        linear_extrude(plate_thickness)
            difference() {
                plate_2d();
                plate_holes();
            }
}

module center_plate_bottom() {
    translate([0, 0, -spacer_height / 2 - plate_thickness])
        linear_extrude(plate_thickness)
            difference() {
                plate_2d();
                plate_holes();
            }
}

module frame_plates() {
    center_plate_top();
    center_plate_bottom();
}

frame_plates();
