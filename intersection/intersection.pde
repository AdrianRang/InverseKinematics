void setup() {
    size(512, 512);
}

float arm1Dir = 1;
float arm2Dir = 0;

float armLen = 200;

void draw() {
    PVector goal = new PVector(mouseX, mouseY);
    PVector arm2Pos = new PVector(2*width/3, height/2);
    PVector arm1Pos = new PVector(width/3, height/2);

    // Debug lines
    background(0);
    // stroke(255,0,0);
    // strokeWeight(10);
    // point(mouseX, mouseY);
    // stroke(50);
    // strokeWeight(1);
    // drawVector(arm1Pos, goal);
    // drawVector(arm2Pos, goal);

    // check if out of bounds
    // circle(arm1Pos.x, arm1Pos.y, armLen*2);
    // circle(arm2Pos.x, arm2Pos.y, armLen*2);
    if(PVector.dist(goal, arm1Pos) >= armLen || PVector.dist(arm2Pos, goal) >= armLen) { background(255, 0, 0, 100); }

    arm1Dir = atan2(PVector.sub(goal, arm1Pos).y, PVector.sub(goal, arm1Pos).x);
    arm2Dir = atan2(PVector.sub(goal, arm2Pos).y, PVector.sub(goal, arm2Pos).x);
    
    stroke(0, 255, 255);
    strokeWeight(3);
    drawVector(arm1Pos, PVector.fromAngle(arm1Dir).mult(armLen).add(arm1Pos));
    drawVector(arm2Pos, PVector.fromAngle(arm2Dir).mult(armLen).add(arm2Pos));

    fill(255);
    text("Arm 1 direction " + arm1Dir + " rad", 10, 20);
    text("Arm 2 direction " + arm2Dir + " rad", 10, 35);
}

void drawVector(int originX, int originY, PVector vector) {
    line(originX, originY, vector.x, vector.y);
}

void drawVector(PVector origin, PVector vector) {
    line(origin.x, origin.y, vector.x, vector.y);
}