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

}
