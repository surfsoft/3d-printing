$fn = 180;

include <../modules/ScrewHole.scad>
include <../modules/2dFillet.scad>

supportThickness = 5;
wheelDiameter = 85;
wheelWidth = 30;
supportDiameter = wheelDiameter + (supportThickness * 2);
wheelToCenterlineDistance = 106;
screwDia = 4.8;
headDia = 9;
headHeight = 3.5;

module wheelSupport() {
    rotate([0, 45, 0])
    difference() {
    union() {
        rotate([90, 0, 0])
            difference() {
                cylinder(d=supportDiameter, h=wheelWidth, center=true);
                cylinder(d=wheelDiameter, h=wheelWidth, center=true);
            }
    
        rotate([0, 45, 0]) translate([(supportDiameter - supportThickness) / 2, 0, -50]) cube([supportThickness, wheelWidth, 100], center = true);
    
        translate([- (supportDiameter - supportThickness) / 2, 0, -50]) cube([supportThickness, wheelWidth, 100], center = true);
    
        translate([3.75 - (supportDiameter - supportThickness) / 2, 0, -99.5]) rotate([90, 0, 0]) cylinder(d=12.5, h=wheelWidth, center = true);
    }
    
    union() {
    translate([0, 0, supportDiameter / 4]) cube([supportDiameter, wheelWidth, supportDiameter / 2], center = true);
    rotate([0, 45, 0]) translate([0, 0, supportDiameter / 4]) cube([supportDiameter, wheelWidth, supportDiameter / 2], center = true);
    }
}

    
}

module basePlate() {
    
    filletSize = 40;
    plateWidth = 50;
    difference() {
        cube([wheelToCenterlineDistance * 2, plateWidth, supportThickness], center = true);
        translate([-50, 0, 0]) roundheadHole(headDia, screwDia, headHeight, supportThickness);
        translate([50, 0, 0]) roundheadHole(headDia, screwDia, headHeight, supportThickness);
    }

    translate([wheelToCenterlineDistance - (wheelWidth / 2) - (filletSize / 2), - (plateWidth + filletSize) / 2, 0]) rotate([0, 0, 90]) 2dFillet(filletSize, supportThickness);
    
    translate([- (wheelToCenterlineDistance - (wheelWidth / 2) - (filletSize / 2)), - (plateWidth + filletSize) / 2, 0]) rotate([0, 0, 180]) 2dFillet(filletSize, supportThickness);
}

translate([-wheelToCenterlineDistance, 25, 50 - supportThickness]) rotate([0, 0, 90]) wheelSupport();
translate([wheelToCenterlineDistance, 25, 50 - supportThickness]) rotate([0, 0, 90]) wheelSupport();
basePlate();


