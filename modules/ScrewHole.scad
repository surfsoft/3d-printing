module countersunkHole(headDia, threadDia, headHeight, plateThickness) {
    translate([0, 0, headHeight / 2]) cylinder(d1 = threadDia, d2 = headDia, h = headHeight, center = true);
    translate([0, 0, -(plateThickness - headHeight) / 2]) cylinder(d = threadDia, h = plateThickness, center = true);
}

module roundheadHole(headDia, threadDia, headHeight, plateThickness) {
    translate([0, 0, headHeight / 2]) cylinder(d = headDia, h = headHeight, center = true);
    translate([0, 0, -(plateThickness - headHeight) / 2]) cylinder(d = threadDia, h = plateThickness, center = true);
}