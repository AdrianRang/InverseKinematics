void setup() {
    size(512, 512);
}

PVector pos;
PVector arm1End;
PVector arm2End;

float arm1Dir = 0;
float arm2Dir = 0;

float armLen = 100;

void draw() {
    pos = new PVector(width/2, height/2);
    arm1End = new PVector(pos.x + armLen * cos(arm1Dir), pos.y + armLen * sin(arm1Dir));
    arm2End = new PVector(arm1End.x + armLen * cos(arm2Dir + arm1Dir), arm1End.y + armLen * sin(arm2Dir + arm1Dir));
    PVector goal = new PVector(mouseX, mouseY);

    // Check if unreachable
    if(PVector.dist(goal, pos) >= armLen*2) {
        goal = PVector.sub(goal, pos);
        goal.setMag(armLen * 2);
        goal.add(pos);
    };

    background(0);
    stroke(255);
    strokeWeight(1);
    drawVector(pos, arm1End);
    drawVector(arm1End, arm2End);

    // Debug lines
    // stroke(255,0,0);
    // strokeWeight(10);
    // point(mouseX, mouseY);
    // stroke(50);
    // strokeWeight(1);
    // fill(0, 0, 0, 0);
    // circle(pos.x, pos.y, armLen*2);
    // circle(goal.x, goal.y, armLen*2);

    // https://www.desmos.com/calculator/slholxl2de
    float x1 = pos.x - goal.x;
    float y1 = pos.y - goal.y;

    float a = 2 * x1;
    float b = 2 * y1;
    float c = sq(x1) + sq(y1);
    float d = sqrt(sq(armLen) - sq(c)/(sq(a)+sq(b)));
    float m = sqrt(sq(d)/(sq(a)+sq(b)));

    float p1x = x1/2 + b * m;
    float p1y = y1/2 - a * m;

    float p2x = x1/2 - b * m;
    float p2y = y1/2 + a * m;

    PVector p1 = new PVector(-p1x + pos.x, -p1y + pos.y);
    PVector p2 = new PVector(-p2x + pos.x, -p2y + pos.y);

    stroke(255,0,0);
    strokeWeight(5);
    point(p1.x, p1.y);
    // point(p2.x, p2.y);

    arm1Dir = atan2(p1y, p1x) + PI;
    arm2Dir = atan2(-p1.y + goal.y, -p1.x + goal.x) - arm1Dir;
}

void drawVector(int originX, int originY, PVector vector) {
    line(originX, originY, vector.x, vector.y);
}

void drawVector(PVector origin, PVector vector) {
    line(origin.x, origin.y, vector.x, vector.y);
}