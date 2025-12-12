//rotate_extrude(angle = 3, $fn=200) rotate([0, 0, 90]) square([70, 3670]);
include <../modules/ScrewHole.scad>

wedgeLength = 242;
wedgeWidth = 90;

CubePoints = [
  [  0,  0,  0 ],  //0
  [ wedgeLength,  0,  0 ],  //1
  [ wedgeLength,  wedgeWidth,  0 ],  //2
  [  0,  wedgeWidth,  0 ],  //3
  [  0,  0,  12 ],  //4
  [ wedgeLength,  0,  2 ],  //5
  [ wedgeLength,  wedgeWidth,  2 ],  //6
  [  0,  wedgeWidth,  12 ]]; //7
  
CubeFaces = [
  [0,1,2,3],  // bottom
  [4,5,1,0],  // front
  [7,6,5,4],  // top
  [5,6,2,1],  // right
  [6,7,3,2],  // back
  [7,4,0,3]]; // left

/*
curveAngle = 22.5;

intersection() {


translate([0, 100, 0])
rotate([0, 0, -curveAngle / 2]) translate([505, 0, 0]) rotate_extrude(angle = curveAngle, $fn=225) rotate([0, 0, 90]) translate([0, 470, 0]) square([30, 70]);
    
rotate([0, 0, -90]) translate([-112.5, -45, 0]) polyhedron( CubePoints, CubeFaces );

}

*/

outerRadius = 505 + 35;
innerRadius = 505 - 35;

curveAngle = 25;


intersection() {
translate([505 + ((35/2)), 0, 0]) 
union() {
    rotate_extrude(angle = curveAngle, $fn = 200) rotate([0, 0, 90]) translate([0, outerRadius, 0]) square([15, 20]);
    translate([-35, 0, 0]) rotate_extrude(angle = curveAngle + 2, $fn = 200) rotate([0, 0, 90]) translate([0, innerRadius - 20, 0]) square([15, 20]);
}

rotate([0, 0, -76]) translate([-9, -53, 0]) polyhedron( CubePoints, CubeFaces );
}


translate([0, 12.5, 6]) 
difference() {
    cube([75, 25, 12], center = true);
    translate([-25, 0, 2]) countersunkHole(8, 4.5, 4, 12);
    translate([25, 0, 2]) countersunkHole(8, 4.5, 4, 12);
}
