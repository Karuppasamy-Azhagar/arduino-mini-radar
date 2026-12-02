import processing.serial.*;

Serial radarPort;

int currentAngle = 90;
float currentDistance = -1;
final int MAX_RANGE_CM = 200;

void setup() {
  size(900, 600);
  smooth();

  println("Available serial ports:");
  printArray(Serial.list());

  // If the wrong port is selected, replace [0] with the correct index
  // shown in the Processing console, for example Serial.list()[1].
  if (Serial.list().length == 0) {
    println("No serial port found. Connect the Arduino and try again.");
    exit();
  }

  radarPort = new Serial(this, Serial.list()[0], 9600);
  radarPort.bufferUntil('\n');
}

void draw() {
  background(8, 18, 20);
  drawRadarGrid();
  drawSweep();
  drawTarget();

  fill(120, 255, 170);
  textAlign(LEFT);
  textSize(18);
  text("MINI RADAR", 25, 32);
  textSize(14);
  text("Angle: " + currentAngle + " deg", 25, 58);

  String distanceText = (currentDistance < 0)
    ? "No echo / out of range"
    : nf(currentDistance, 0, 1) + " cm";
  text("Distance: " + distanceText, 25, 80);
  text("Range display: 0-" + MAX_RANGE_CM + " cm", 25, 102);
}

void drawRadarGrid() {
  float cx = width / 2.0;
  float cy = height - 45;
  float r = min(width * 0.43, height * 0.78);

  stroke(40, 180, 110);
  strokeWeight(2);
  noFill();

  // Semicircular range arcs
  for (int i = 1; i <= 4; i++) {
    float d = r * i / 4.0;
    arc(cx, cy, d * 2, d * 2, PI, TWO_PI);
  }

  // Angle guide lines
  for (int a = 0; a <= 180; a += 30) {
    float x = cx + r * cos(radians(180 - a));
    float y = cy - r * sin(radians(180 - a));
    line(cx, cy, x, y);
  }

  // Baseline
  line(cx - r, cy, cx + r, cy);

  fill(120, 255, 170);
  textAlign(CENTER);
  textSize(12);
  for (int a = 0; a <= 180; a += 30) {
    float x = cx + (r + 22) * cos(radians(180 - a));
    float y = cy - (r + 22) * sin(radians(180 - a));
    text(a + "°", x, y);
  }

  text("50", cx + 8, cy - r * 0.25);
  text("100", cx + 8, cy - r * 0.50);
  text("150", cx + 8, cy - r * 0.75);
  text("200 cm", cx + 8, cy - r);
}

void drawSweep() {
  float cx = width / 2.0;
  float cy = height - 45;
  float r = min(width * 0.43, height * 0.78);

  float a = radians(180 - currentAngle);
  float x = cx + r * cos(a);
  float y = cy - r * sin(a);

  stroke(80, 255, 140);
  strokeWeight(3);
  line(cx, cy, x, y);
}

void drawTarget() {
  if (currentDistance < 0 || currentDistance > MAX_RANGE_CM) return;

  float cx = width / 2.0;
  float cy = height - 45;
  float r = min(width * 0.43, height * 0.78);
  float scaled = map(currentDistance, 0, MAX_RANGE_CM, 0, r);
  float a = radians(180 - currentAngle);
  float x = cx + scaled * cos(a);
  float y = cy - scaled * sin(a);

  noStroke();
  fill(255, 90, 70);
  circle(x, y, 13);
}

void serialEvent(Serial p) {
  String line = p.readStringUntil('\n');
  if (line == null) return;

  line = trim(line);
  String[] values = split(line, ',');
  if (values.length != 2) return;

  try {
    int angle = int(values[0]);
    float distance = float(values[1]);

    if (angle >= 0 && angle <= 180) currentAngle = angle;
    currentDistance = distance;
  } catch (Exception e) {
    println("Ignored serial line: " + line);
  }
}
