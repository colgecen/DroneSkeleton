// F450 gövde + 1050 pervane kafesi - Merkezi parametre dosyasi
// Tum olcüler milimetredir.
// F450 referansi: motor eksenleri arasi capraz 450mm, X-desen (45-135-225-315),
// 50mm merkez plaka, M3 kolon, 16x19 motor vida deseni, 10x4.5 pervane.

$fn = 64;

// ---------- Genel ----------
f450_motor_distance = 450;   // motor eksenleri arasi capraz mesafe
f450_arm_angle      = 45;    // kol acisi (X deseni: 45-135-225-315)

// ---------- Merkez plakalar ----------
plate_width        = 50;     // merkez plaka genisligi
plate_thickness    = 1.5;    // plaka kalinligi
spacer_height      = 32;     // ust/alt plaka arasi kolon boyu
spacer_radius      = 2.5;    // ara kolon yaricapi
spacer_hole_r      = 1.7;    // M3 kolon deligi
arm_mount_r        = 34;     // kolun plakaya girdigi yaricap

// ---------- Kollar ve motor yuvalari ----------
arm_width          = 12;     // kol genisligi
arm_thick_center   = 4;      // kol orta kalinligi
arm_thick_end      = 2.5;    // kol ucu kalinligi
motor_mount_r      = 16;     // motor yuvasi dis yaricapi
motor_mount_h      = 3;      // motor yuvasi kalinligi
motor_hole_pat     = 16;     // motor vida deseni (16x19)
motor_hole_pat2    = 19;
motor_hole_r       = 1.7;    // M3 motor vidasi
motor_shaft_r      = 2.2;    // merkez mil deligi

// cift kat kol (alt + ust profil) + aralarindaki truss cubukleri
arm_double_layer_gap = 5;    // alt ve ust kol katlari arasi bosluk
arm_truss_radius    = 1.4;   // truss cubuk yaricapi (ucgen truss)
arm_truss_segments  = 6;     // kol boyunca truss bolme sayisi

// ---------- Inis takimi ----------
leg_attach_r       = 130;    // bacagin kola baglandigi yaricap
leg_length         = 110;    // bacak (asma) uzunlugu
leg_radius         = 3;      // bacak tup yaricapi
foot_length        = 70;     // ayak uzunlugu
foot_radius        = 4;      // ayak tup yaricapi
foot_drop          = 6;      // ayagin orta noktasindaki hafif cukur (mm)
foot_curl          = 8;      // uclardaki yukari kivrilma
ground_clearance   = 60;     // yer boslugu (kafes alti dahil kontrol)

// ---------- 1050 Pervane kafesi ----------
prop_diameter      = 254;    // 1050 = 10" = 254mm
prop_lift          = 3.5;    // pervanenin motor yuvasindan yuksekligi
cage_inner_d       = 270;    // kafes ic capi (pervaneye 8mm pay)
cage_ring_r        = 5;      // halka kesit yaricapi
cage_ring_spacing  = 42;     // alt/ust halka arasi
cage_top_angle_deg = 135;    // kafes tepesi "135 derece" (yassi kubbe) acisi
cage_top_radius    = 18;     // 135° tepelik capra cap (ic cap)
cage_spokes        = 8;      // dikey parmaklik sayisi
cage_spoke_r       = 2;      // parmaklik yaricapi
cage_spoke_angle   = 135;    // parmakliklarin etrafa acilma acisi (135° = yassi)
cage_hub_r         = 22;     // merkez gocuk yaricapi
cage_hub_h         = 3;      // gocuk kalinligi
cage_hub_lift      = 2;      // gocugun motor yuvasi ustunden yuksekligi
cage_hole_r        = 1.7;    // M3 kafes montaj vidasi
cage_hole_pat      = 16;     // 16x19 desen (motor yuvasiyla ayni)
cage_hole_pat2     = 19;

// ---------- Gorsellestirme ----------
show_props         = true;   // pervaneleri goster (yazdirilabilir degil)
