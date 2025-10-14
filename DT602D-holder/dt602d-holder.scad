$fn = 180;

module support() {
    h1 = 20;
    h2 = 11;
    h3 = 2;
    max = 14;
    min = 12;
    
    translate([0, 0, h1 / 2]) cylinder(h=h1, r1=max, r2=min, center = true);
    translate([0, 0, h1 + (h2 / 2)]) cylinder(h=h2, r1=min, r2=max, center = true);
    translate([0, 0, h1 + h2]) scale([max, max, 4]) sphere(d=h3);
}

module screwHole(screwHeadDia = 9, screwDia = 5, overallHeight, screwHeadHeight = 3.5) {
    cylinder(h=overallHeight, d = screwDia, center = true);
    translate([0, 0, (overallHeight - screwHeadHeight) / 2]) cylinder(h=screwHeadHeight, d = screwHeadDia, center = true);
}

module basePlate() {
    
    bpDepth = 5;
    bpWidth = 56 + (28 * 2) + 1;
    bpHeight = 28;
    
    difference() {
    union() {
            translate([(bpWidth - bpHeight) / 2, 0, 0]) cylinder(h = bpDepth, d = bpHeight, center = true);
            translate([-(bpWidth - bpHeight) / 2, 0, 0]) cylinder(h = bpDepth, d = bpHeight, center = true);
            cube([bpWidth - bpHeight, bpHeight, bpDepth], center = true);
        }
        translate([-20, 0, 0]) screwHole(overallHeight = 5);
        translate([20, 0, 0]) screwHole(overallHeight = 5);
    }
    translate([-(bpWidth - bpHeight) / 2, 0, bpDepth / 2]) support();
    translate([(bpWidth - bpHeight) / 2, 0, bpDepth / 2]) support();

}

basePlate();