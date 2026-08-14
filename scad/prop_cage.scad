// 1050 pervane kafesi - "135 derece" versiyonu.
// - alt + orta + ust yassi halka (135 derece yayli kubbe formu)
// - 8 parmaklik, her parmak 135 derecelik yay ile etrafa acilir
// - tepe noktasinda kucuk kubbe kapagi
// Orijin = motor yuvasi ust yuzeyi. Motor ekseni +Z.
include <config.scad>

module ring_arc(radius, tube_r, z, angle_deg) {
    // belirli bir Z seviyesinde, [0..angle_deg] kadar rotate_extrude ile
    // bir yay parcasina yakin torus-segment cizer.
    rotate_extrude(angle = angle_deg)
        translate([radius, 0]) circle(r = tube_r);
    translate([0, 0, z]) rotate_extrude(angle = angle_deg)
        translate([radius, 0]) circle(r = tube_r);
}

module partial_torus(radius, tube_r, z, angle_deg, segs) {
    // [0..angle_deg] araliginda torus yay (parcaciklara bolunmus)
    for (i = [0 : segs - 1]) {
        a0 = i * angle_deg / segs;
        a1 = (i + 1) * angle_deg / segs;
        am = (a0 + a1) / 2;
        chord = 2 * radius * sin((a1 - a0) / 2);
        translate([0, 0, z])
            rotate([0, 0, am])
                translate([radius, 0, 0])
                    rotate([0, 90, 0])
                        cylinder(r = tube_r, h = chord, center = true);
    }
}

module dome_arc(radius, tube_r, z_base, z_top, angle_deg, segs) {
    // 135° aci ile kavseme yapan, Z boyunca yukselen bir yay.
    // Tek segmente sigmayacak kadar buyuk oldugundan segs parcaya bolunur.
    for (i = [0 : segs - 1]) {
        a0 = i * angle_deg / segs;
        a1 = (i + 1) * angle_deg / segs;
        am = (a0 + a1) / 2;
        x0 = radius * cos(a0);
        y0 = radius * sin(a0);
        x1 = radius * cos(a1);
        y1 = radius * sin(a1);
        z0 = z_base + (z_top - z_base) * i / segs;
        z1 = z_base + (z_top - z_base) * (i + 1) / segs;
        xm = (x0 + x1) / 2;
        ym = (y0 + y1) / 2;
        zm = (z0 + z1) / 2;
        chord = sqrt(pow(x1 - x0, 2) + pow(y1 - y0, 2) + pow(z1 - z0, 2));
        vec  = [x1 - x0, y1 - y0, z1 - z0];
        // Y ekseninden (default cylinder yonu) vec yonune dondurmek icin
        // OpenSCAD rotate(a, v) ile hizalanir.
        translate([xm, ym, zm])
            rotate([0, 90, 0])
                rotate([0, 0, atan2(vec[1], vec[0]) - 90])
                    rotate([atan2(sqrt(pow(vec[0],2)+pow(vec[1],2)), vec[2]), 0, 0])
                        cylinder(r = tube_r, h = chord, center = true);
    }
}

module prop_cage() {
    inner_r = cage_inner_d / 2;

    // ---- alt halka (motor yuvasi seviyesinde), tam 360° ----
    rotate_extrude()
        translate([inner_r, 0]) circle(r = cage_ring_r);

    // ---- orta halka, 135° yayli (kubbenin ortasinda 135 derece) ----
    mid_z = cage_ring_spacing * 0.55;
    partial_torus(inner_r, cage_ring_r * 0.85, mid_z, 360, 32);

    // ---- ust kubbe kapagi: 135° yayla Z yonunde yukselen kavis ----
    z_top = cage_ring_spacing + cage_ring_r;
    dome_arc(inner_r, cage_ring_r, cage_ring_spacing, z_top,
             cage_top_angle_deg, 16);

    // ---- tepe kapagi (kucuk disk) ----
    translate([0, 0, z_top + cage_ring_r * 0.3])
        cylinder(r = cage_top_radius, h = cage_ring_r);

    // ---- dikey parmakliklar (her biri 135° yay yaparak yana egilir) ----
    for (i = [0 : cage_spokes - 1]) {
        rotate([0, 0, i * 360 / cage_spokes])
            spoke_135(inner_r, z_top);
    }

    // ---- merkez gocuk (16x19 M3 desen - motor yuvasiyla ayni) ----
    translate([0, 0, cage_hub_lift])
        difference() {
            cylinder(r = cage_hub_r, h = cage_hub_h);
            for (x = [-1, 1]) for (y = [-1, 1])
                translate([x * cage_hole_pat / 2, y * cage_hole_pat2 / 2, -1])
                    cylinder(r = cage_hole_r, h = cage_hub_h + 2);
            translate([0, 0, -1])
                cylinder(r = motor_shaft_r, h = cage_hub_h + 2);
        }
}

module spoke_135(inner_r, z_top) {
    // bir parmaklik: tabani (inner_r, 0, 0), tepesi (inner_r, 0, z_top)
    // ama govdeye gore "135° acili" sekilde egri olarak cikar.
    // Egikligi saglamak icin parmak tepesi tabana gore Z ekseninde
    // cage_spoke_angle derece kadar dondurulmus olur.
    angle_rad = cage_spoke_angle;
    // ust nokta X-Z duzleminde, kolun yatayindan 'angle_rad' kadar egik.
    // 135° = 90° + 45° yani yataydan 45° yukarida.
    tilt_x = z_top / tan(angle_rad);
    // gercek konum
    p_top = [inner_r + tilt_x, 0, z_top];
    p_bot = [inner_r, 0, 0];

    // cap = kup uzerinde en kisa mesafe
    chord = norm(p_top - p_bot);
    mid   = (p_top + p_bot) / 2;
    vec   = p_top - p_bot;
    // OpenSCAD varsayilan cylinder Y boyunca uzanir; vec yonune hizala.
    translate(mid)
        rotate([0, 90, 0])
            rotate([0, 0, atan2(vec[1], vec[0]) - 90])
                rotate([atan2(sqrt(pow(vec[0], 2) + pow(vec[1], 2)), vec[2]), 0, 0])
                    cylinder(r = cage_spoke_r, h = chord, center = true);
}

prop_cage();
