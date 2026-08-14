// F450 kollari ve motor yuvalari - cift kat truss kol
// Kol iki paralel cubuk (ust + alt profil) + aralarinda diyagonal
// ucgen truss cubukleri ile guclendirilir.
// Kol +X yonunde tanimlanir, f450_arms() ile 45 derece deseninde yerlesir.
include <config.scad>

module motor_mount() {
    translate([0, 0, (motor_mount_h + arm_thick_end) / 2])
        difference() {
            cylinder(r = motor_mount_r, h = motor_mount_h, center = true);
            for (x = [-1, 1]) for (y = [-1, 1])
                translate([x * motor_hole_pat / 2, y * motor_hole_pat2 / 2, 0])
                    cylinder(r = motor_hole_r, h = motor_mount_h + 1, center = true);
            cylinder(r = motor_shaft_r, h = motor_mount_h + 1, center = true);
        }
}

module chord(r_inner, r_outer, z_center, radius) {
    // iki nokta arasinda (r_inner..r_outer, X yonu) bir cubuk
    hull() {
        translate([r_inner, 0, z_center]) sphere(r = radius);
        translate([r_outer, 0, z_center]) sphere(r = radius);
    }
}

module truss_diagonal(r_inner, r_outer, z_low, z_high, side, seg_idx, total) {
    // tek bir diyagonal cubuk (sol veya sag yarida zig-zag)
    // side = +1 veya -1: Z yonundeki yari secimi
    z_start = z_low;
    z_end   = (seg_idx % 2 == 0) ? z_high : z_low;
    x_start = r_inner + seg_idx * (r_outer - r_inner) / total;
    x_end   = r_inner + (seg_idx + 1) * (r_outer - r_inner) / total;
    // ayni kenarda (side) kalarak bir sonraki segmente aktarilan Z
    z_next  = (seg_idx % 2 == 0) ? z_low : z_high;

    hull() {
        translate([x_start, 0, z_start]) sphere(r = arm_truss_radius);
        translate([x_end,   0, z_next])  sphere(r = arm_truss_radius);
    }
}

module f450_arm() {
    r_outer = f450_motor_distance / 2;
    r_inner = arm_mount_r + 6;
    motor_plate_offset = 12;
    z_low  = -arm_double_layer_gap / 2;
    z_high = +arm_double_layer_gap / 2;

    // iki ana kol cubugu (ust + alt profil)
    chord(r_inner, r_outer - motor_plate_offset, z_low,  arm_width / 2);
    chord(r_inner, r_outer - motor_plate_offset, z_high, arm_width / 2);

    // govde tarafinda biten kisa capraz baglanti (kol kokunu guclendirir)
    hull() {
        translate([r_inner, 0, z_low])  sphere(r = arm_width / 2);
        translate([r_inner, 0, z_high]) sphere(r = arm_width / 2);
    }

    // motor tarafinda biten capraz baglanti (motor yuvasi altinda)
    hull() {
        translate([r_outer - motor_plate_offset, 0, z_low])  sphere(r = arm_width / 2);
        translate([r_outer - motor_plate_offset, 0, z_high]) sphere(r = arm_width / 2);
    }

    // zig-zag ucgen truss cubukleri (Pratt tarzi)
    for (i = [0 : arm_truss_segments - 1])
        truss_diagonal(r_inner, r_outer - motor_plate_offset,
                       z_low, z_high, +1, i, arm_truss_segments);

    // motor yuvasi
    translate([r_outer, 0, 0]) motor_mount();
}

module f450_arms() {
    for (a = [f450_arm_angle:90:360]) rotate(a) f450_arm();
}

f450_arms();
