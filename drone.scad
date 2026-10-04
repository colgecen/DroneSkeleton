// ============================================================================
//  S500 quadcopter — full assembly (drone.scad)
// ----------------------------------------------------------------------------
//  All *_model.scad files contain a single exported `polyhedron`, already
//  positioned at its FINAL location: centered on the origin in X/Y and at the
//  correct Z height. So the parts are simply unioned together.
//
//  Symmetry analysis of the source parts (performed while building this file):
//    arm.scad               -> 4-fold symmetric  => ONE file = all 4 arms
//    leg.scad               -> 4-fold symmetric  => ONE file = all 4 legs
//    rail-support.scad      -> ~180° symmetric   => file holds a pair,
//                                                  replicate every 90° -> 4 (not 8)
//    rail-support-grommet.scad -> ~180° symmetric => same, replicate -> 4 (not 8)
//    rail.scad              -> no symmetry       => a single bar (2 needed,
//                                                  placed front/back, not left/right)
//    top/bottom-plate, battery* -> single, centered parts (used as-is)
//
//  => The only parts that must be DUPLICATED are the rails (2) and the
//     rail-support / grommet dampers (4). Everything else is already a
//     complete set and is used exactly once.
// ============================================================================

// ---- per-part wrappers (include inlines the exported polyhedron) ----------
module arm()            { include <arm.scad>; }
module leg()            { include <leg.scad>; }
module top_plate()      { include <top-plate.scad>; }
module bottom_plate()   { include <bottom-plate.scad>; }
module battery_plate()  { include <battery-plate.scad>; }
module battery_support(){ include <battery-support.scad>; }
// NOTE: rail-support.scad / rail-support-grommet.scad ALREADY contain a full
// set of 4 dampers (one at each ~15/105/195/285° corner, radius ~38). The
// file is used once (no loop) to get all 4 + 4.
module rail_support()   { include <rail-support.scad>; }
module grommet()        { include <rail-support-grommet.scad>; }
module rail()           { include <rail.scad>; }

// propeller-guard.scad exports ready-made `propeller_guard()` /
// `propeller_guard_wall()` modules (the STL already carries its own
// placement transform), so it is pulled in at top level with `use`
// instead of being wrapped like the bare-polyhedron parts above.
use <propeller-guard.scad>;

// ---- configuration ---------------------------------------------------------
rail_offset    = 45;       // X offset for the two front/back rails
battery_center = [-44.17, 0, 0];   // shift battery sub-assembly to dead center

// ---- assembly --------------------------------------------------------------
union() {
    // --- structural frame (complete 4-arm + 4-leg sets, correct Z) ----------
    color("silver")     arm();
    color("darkgray")   leg();
    color("gray")       top_plate();
    color("gray")       bottom_plate();

    // --- battery sub-assembly, shifted to the exact center (as-is) ----------
    translate(battery_center) {
        color("orange") battery_support();
        color("black")  battery_plate();
    }

    // --- vibration dampers: each file already holds a full set of 4 ---------
    color("red")   rail_support();
    color("black") grommet();

    // --- two rails, rotated 90° more (270° -> 0°/360°) ----------------------
    rotate([0, 0, 0]) translate([ rail_offset, 0, 0]) color("blue") rail();
    rotate([0, 0, 0]) translate([-rail_offset, 0, 0]) color("blue") rail();

    // --- one propeller guard bolted under each arm tip ----------------------
    // The arm tip is a circular pad of R = 19.50 mm whose centre sits at
    // axial 236.34 (NOT at the arm's outermost point, r = 256.09), and the
    // guard's mounting boss is a R = 19.6 mm pad - i.e. the two are the same
    // footprint, so the boss has to be centred on the PAD, 19.75 mm inboard of
    // the arm tip.  Pad underside is Z = 32.72 at the pad centre and domes up
    // to 34.20 at the rim; propeller_guard() puts the boss top face on Z = 0,
    // so seating it on 32.72 gives contact at the pad centre.
    guard_r = 242.80;   // arm tip PAD centre radius, nudged out ~2mm
    guard_z = 32.72;    // pad underside = boss seating plane
    guard_scale = 1.0;  // enlarge guard footprint about its boss (1.0 = as-is)
    // Askıda başta guard_x/guard_y ile ince kaydır: guard_x=kol ekseni boyunca
    // (-drone merkezine doğru, +uça doğru), guard_y=kol eksenine dik (+ sola).
    guard_x = 1.0;   // mm, kol ekseninde kaydırma
    guard_y = -2.0;   // mm, yanlara kaydırma
    guard_wall = 40;  // sadece kavisli dış yayı yukarı yükselten yükseklik (0 = düz STL)
    for (a = [45, 135, 225, 315])
        rotate([0, 0, a]) translate([guard_r, 0, guard_z])
            translate([guard_x, guard_y, 0])
            color("green") {
                if (guard_wall > 0) propeller_guard_wall(guard_scale, guard_wall);
                else                propeller_guard(guard_scale);
            }

}
