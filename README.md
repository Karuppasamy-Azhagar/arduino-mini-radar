# Ultrasonic Mini Radar

An Arduino-based ultrasonic radar demonstration that scans the surrounding area with an HC-SR04 distance sensor mounted on a servo motor. The Arduino sends angle and distance measurements to a desktop Processing sketch for radar-style visualization.

## Project Overview

- **Controller:** Arduino UNO
- **Distance sensor:** HC-SR04 ultrasonic sensor
- **Actuator:** Servo motor
- **Visualization:** Processing (desktop application)
- **Serial communication:** USB serial at 9600 baud

## Features

- Servo-driven scan across the configured angular range.
- Ultrasonic distance measurement at each scan position.
- Serial transmission of angle and distance values.
- Real-time radar-style visualization in Processing.
- Detection display limited to the configured 200 cm range.

## Hardware Components

- Arduino UNO
- HC-SR04 ultrasonic sensor
- Servo motor (SG90-compatible)
- Jumper wires
- USB cable
- Computer running Processing

## Pin Connections

| Component | Signal | Arduino UNO |
|---|---|---|
| HC-SR04 | VCC | 5V |
| HC-SR04 | GND | GND |
| HC-SR04 | TRIG | D10 |
| HC-SR04 | ECHO | D11 |
| Servo | Signal | D9 |
| Servo | VCC | 5V supply, subject to current requirements |
| Servo | GND | GND |

Use a suitable regulated supply if the servo draws more current than the board can provide. Connect the external supply ground to Arduino GND. Avoid unsafe power-rail connections.

## Repository Files

- `mini_radar.ino` — Arduino firmware for scanning and distance measurement.
- `radar_processing.pde` — Processing sketch for radar visualization.
- `components.txt` — component list.

## Setup and Operation

1. Open `mini_radar.ino` in Arduino IDE.
2. Select Arduino UNO and the correct serial port.
3. Upload the firmware.
4. Close Serial Monitor so Processing can access the serial port.
5. Open `radar_processing.pde` in Processing.
6. Select the correct serial port if required and run the sketch.
7. Keep both programs configured for 9600 baud.

The Arduino sends readings as `angle,distance`. A distance value of `-1` indicates that no echo was detected.

## Implementation Notes

The supplied README describes the recreated pin arrangement in the source. Verify the pin connections against the actual hardware before use, especially if the physical build used a different arrangement. The radar visualization is rendered on the connected computer, not on the Arduino itself.

## Project Author

Karuppasamy Azhagar — Second-Year Electronics and Communication Engineering student.


## Circuit Diagram

The source-checked wiring schematic is available here:

![Ultrasonic Mini Radar wiring schematic](circuit/ultrasonic-mini-radar-wiring.svg)

[Open the SVG circuit diagram](circuit/ultrasonic-mini-radar-wiring.svg)

## Real-Time Working Images

![Ultrasonic mini radar project photo](WhatsApp%20Image%202026-12-04%20at%2011.11.46%20PM.jpeg)

[Watch the project demonstration video](WhatsApp%20Video%202026-12-04%20at%2011.11.44%20PM.mp4)
