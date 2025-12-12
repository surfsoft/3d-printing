//$fn=45;

caseWidthOverall = 85;
caseHeightOverall = 250;

screenDiameter = 72;
bevelWidth = 2.5;

grillHeight = 50;
grillWidth = caseWidthOverall - (bevelWidth * 2);


module speakerGrill() {
    
    horizontalLines = 20;
    lineWidth = grillHeight / ((horizontalLines * 2) + 1);
    
    // Horizontals
    translate([0, - (lineWidth * 2 * horizontalLines / 2) + lineWidth, 0])
    for(i = [0 : 1 : horizontalLines - 1] ) {
        translate([0, (i * lineWidth * 2), 0]) cube([grillWidth, lineWidth, lineWidth * 2], center = true);
    }
    
    // verticals
    verticalLines = round(((grillWidth / lineWidth) + 1) / 2);
    translate([- (lineWidth * 2 * verticalLines / 2) + lineWidth, 0, 0])
    for(i = [0 : 1 : verticalLines - 1] ) {
        translate([i * lineWidth * 2, 0, - lineWidth / 2]) cube([lineWidth, grillHeight, lineWidth], center = true);
    }
    
}

module logo() {
    textSize = 15;
    translate([0, 0, 0]) letterOutline("H", textSize);
    translate([textSize, 0, 0]) letterOutline("A", textSize);
    translate([textSize * 2, 0, 0]) letterOutline("L", textSize);
    
}

module letterOutline(letter, textSize = 10) {
    textHeight = 1;
    difference() {
        linear_extrude(height=textHeight) text(halign = "center", valign = "middle", letter, size = textSize);
        translate([0, 0.25, 0]) linear_extrude(height=textHeight) text(halign = "center", valign = "middle", letter, size = textSize - 1);
    }

}    

logo();
//speakerGrill();
