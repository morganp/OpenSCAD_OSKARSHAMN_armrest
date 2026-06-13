/*
 * IKEA OSKARSHAMN Armrest
 *
 * Parametric armrest replacement/addon for the IKEA OSKARSHAMN chair.
 * Adjust parameters below to fit your measurements.
 *
 * Print orientation: flat side down (no supports needed for base shape)
 */

include <BOSL2/std.scad>

$fn = 64;

// --- Parameters ---

// Overall dimensions (measure your chair)
ARM_W      = 70;   // width  (left-right)
ARM_D      = 220;  // depth  (front-back)
ARM_H      = 30;   // height (thickness)

// Rounding
CORNER_R   = 8;    // horizontal corner radius
TOP_ROUND  = 3;    // top-edge rounding

// Padding / comfort dip (set to 0 for flat top)
DIP_DEPTH  = 4;    // how deep the palm dip sits

// Clearance for fit adjustments
CLEARANCE  = 0.2;

// --- Main Body ---

cuboid(
    [ARM_W, ARM_D, ARM_H],
    rounding = TOP_ROUND,
    edges    = TOP,
    anchor   = BOTTOM
);
