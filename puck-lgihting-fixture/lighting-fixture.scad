module postMount() {
    postSize = 50;
    mountThickness = 5;
    mountLength = 75;
    screwDiameter = 4.5;
    difference() {
        cube([postSize + mountThickness, postSize + mountThickness, mountLength], center = true);
        translate([mountThickness / 2, mountThickness / 2, 0]) cube([postSize, postSize, mountLength], center = true);
        translate([0, 0, 16.66]) rotate([0, 90, 0]) cylinder(h = 100, d = screwDiameter, center = true, $fn=90);
        translate([0, 0, 16.66]) rotate([90, 0, 0]) cylinder(h = 100, d = screwDiameter, center = true, $fn=90);
    }
}

module spotMount() {
    mountHeight = 50;
    lightDiameter = 70;
    mountDiameter = lightDiameter + 10;
    screwHoleSeparation = 60;
    screwHoleDiameter = 2.5;
    intersection() {
        translate([0, 0, mountDiameter / 2]) cube([mountDiameter + 20, mountDiameter + 20, mountDiameter], center = true);
        rotate([0, 30, 0]) difference() {
            cylinder(h = mountHeight, d = mountDiameter, center = true);
            translate([- screwHoleSeparation / 2, 0, 0]) cylinder(h = mountHeight, d = screwHoleDiameter, center = true, $fn=90);
            translate([screwHoleSeparation / 2, 0, 0]) cylinder(h = mountHeight, d = screwHoleDiameter, center = true, $fn=90);
        }
    }
}

module lightMount() {
    separation = 40;
    rotate([0, 0, 0]) translate([separation, 0, 0]) spotMount();
    rotate([0, 0, 120]) translate([separation, 0, 0]) spotMount();
    rotate([0, 0, 240]) translate([separation, 0, 0]) spotMount();
}

module lightingFixture() {
    lightMount();
    translate([-75, 0, 37.5]) rotate([0, 0, 135]) postMount();
}

lightingFixture();