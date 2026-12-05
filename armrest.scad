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

/*cuboid(
    [ARM_W, ARM_D, ARM_H],
    rounding = TOP_ROUND,
    edges    = TOP,
    anchor   = BOTTOM
);*/

WALL_T      =   5; 
CHAIR_ARM_W =  72-15; //5mm of compression fit
CLIP_W      = 30; // Width of Clip
CLIP_D      = 50; // Depth of clip on Chair
CHAIR_ARM_RADIUS = 35;

INSIDE_RADIUS_OFFSET = (CHAIR_ARM_W/2.0)-CHAIR_ARM_RADIUS;
ROUNDING = 10;
ROUNDING_inside_right = 10;

// Top
//cuboid(
 //   [CHAIR_ARM_W+2*WALL_T, CLIP_W, WALL_T],
  //  rounding = 2,
//    anchor   = BOTTOM
//);
//    rounding = TOP_ROUND,
//    edges    = TOP,

difference(){
// Outside
cuboid(
    [CHAIR_ARM_W+(2*WALL_T), CLIP_W, CLIP_D],
    rounding = ROUNDING,
    anchor   = TOP
);
//    rounding = ALL,

// Inside Grip
  translate([-(CHAIR_ARM_RADIUS/4.0),0,-WALL_T]){
    cuboid(
      [CHAIR_ARM_W-(CHAIR_ARM_RADIUS/2.0), CLIP_W+20, CLIP_D],
      rounding = ROUNDING_inside_right,
      anchor   = TOP
    );
    //translate([+(CHAIR_ARM_RADIUS/4.0),0,-(CHAIR_ARM_RADIUS/2.0)]){
    //  cuboid(
    //    [CHAIR_ARM_W, CLIP_W+20, CLIP_D-(CHAIR_ARM_RADIUS/2.0)],
    //    rounding = ROUNDING,
    //    anchor   = TOP
     // );
    //}
  }
  
  //Need to make this a quater circle
  translate([INSIDE_RADIUS_OFFSET,0,-WALL_T-CHAIR_ARM_RADIUS]){
    rotate([90,0,0]) {
      cylinder(CLIP_W+20,r=CHAIR_ARM_RADIUS,center=true);
    }
  }
  

}





