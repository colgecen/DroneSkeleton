// F450 inis takimi - zarif/sekilli versiyon.
// Her bacak uc parcadan olusur:
//   1) kol kelepcesi + mafsal topuzu
//   2) S-egrili karbon gorunumlu dikey bacak
//   3) uca dogru genisleyen, ucu yukari kivrilan kayak ayak
include <config.scad>

module landing_clamp() {
    // kolu saran dikdortgen kelepce + iki yan kapak
    attach_x = leg_attach_r;
    z_center = -3;
    difference() {
        union() {
            // govde
            translate([attach_x, 0, z_center])
                cube([10, arm_width + 4, 6], center = true);
            // ust ve alt flans
            translate([attach_x, 0, z_center + 3])
                cube([12, arm_width + 6, 1.5], center = true);
            translate([attach_x, 0, z_center - 3])
                cube([12, arm_width + 6, 1.5], center = true);
        }
        // M3 kelepce vidasi (yatay)
        rotate([0, 90, 0])
            translate([attach_x, 0, z_center])
                cylinder(r = 1.7, h = 14, center = true);
    }
    // mafsal topuzu (bacagin bukuldugu bolge)
    translate([attach_x, 0, z_center - 4])
        sphere(r = leg_radius + 1.5);
}

module s_curved_leg() {
    // orta noktasi geriye dogru kavis yapan S-sekilli bacak
    attach_x = leg_attach_r;
    top_z    = -leg_radius - 2;
    bot_z    = -leg_length;
    mid_z    = (top_z + bot_z) / 2;
    mid_x    = attach_x + 14;          // geriye dogru 14mm cikma

    hull() {
        translate([attach_x, 0, top_z]) sphere(r = leg_radius);
        translate([mid_x,    0, mid_z]) sphere(r = leg_radius);
        translate([attach_x + 8, 0, bot_z]) sphere(r = leg_radius);
    }
}

module ski_foot() {
    // kavisli, uclari yukari dogru kalkik kayak ayak
    // X ekseni = kol yonu (+X); ayak Y ekseni boyunca uzanir.
    attach_x = leg_attach_r + 8;
    foot_z   = -leg_length;
    half     = foot_length / 2;

    // orta profil (hafif cukurlu)
    hull() {
        translate([attach_x, -half, foot_z + foot_drop])
            sphere(r = foot_radius);
        translate([attach_x, 0,    foot_z])
            sphere(r = foot_radius);
        translate([attach_x, +half, foot_z + foot_drop])
            sphere(r = foot_radius);
    }

    // uclardaki yukari kivrilma (skate tipi burun)
    hull() {
        translate([attach_x, -half, foot_z + foot_drop])
            sphere(r = foot_radius);
        translate([attach_x, -half - foot_curl, foot_z + foot_drop + foot_curl])
            sphere(r = foot_radius - 0.5);
    }
    hull() {
        translate([attach_x, +half, foot_z + foot_drop])
            sphere(r = foot_radius);
        translate([attach_x, +half + foot_curl, foot_z + foot_drop + foot_curl])
            sphere(r = foot_radius - 0.5);
    }

    // alt yuze teget ince kaydirici cubuk (zemine temas)
    translate([attach_x, 0, foot_z + foot_drop - foot_radius])
        rotate([90, 0, 0])
            cylinder(r = foot_radius * 0.6, h = foot_length + foot_curl, center = true);
}

module landing_leg() {
    landing_clamp();
    s_curved_leg();
    ski_foot();
}

module landing_gear() {
    for (a = [f450_arm_angle:90:360]) rotate(a) landing_leg();
}

landing_gear();
