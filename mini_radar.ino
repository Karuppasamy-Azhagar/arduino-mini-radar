#include <Servo.h>

const byte SERVO_PIN = 9;
const byte TRIG_PIN  = 10;
const byte ECHO_PIN  = 11;

Servo radarServo;

long readDistanceCm() {
  digitalWrite(TRIG_PIN, LOW);
  delayMicroseconds(3);
  digitalWrite(TRIG_PIN, HIGH);
  delayMicroseconds(10);
  digitalWrite(TRIG_PIN, LOW);

  // Timeout prevents the program from waiting too long if no echo returns.
  unsigned long duration = pulseIn(ECHO_PIN, HIGH, 30000UL);
  if (duration == 0) return -1;  // No echo / out of range

  return (long)(duration * 0.0343 / 2.0);
}

void setup() {
  pinMode(TRIG_PIN, OUTPUT);
  pinMode(ECHO_PIN, INPUT);
  radarServo.attach(SERVO_PIN);

  Serial.begin(9600);
  radarServo.write(0);
  delay(500);
}

void scanAt(int angle) {
  radarServo.write(angle);
  delay(35);  // Allow the servo to move before measuring

  long distance = readDistanceCm();

  // Processing receives one line: angle,distance
  // A distance of -1 means no echo was detected.
  Serial.print(angle);
  Serial.print(',');
  Serial.println(distance);
}

void loop() {
  for (int angle = 0; angle <= 180; angle += 2) {
    scanAt(angle);
  }

  for (int angle = 180; angle >= 0; angle -= 2) {
    scanAt(angle);
  }
}
