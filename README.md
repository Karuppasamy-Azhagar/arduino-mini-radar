# Arduino UNO Mini Radar

A simple scanning radar demonstration using an Arduino UNO, an HC-SR04 ultrasonic
sensor, and an SG90-compatible servo motor. The Arduino rotates the sensor,
measures distance, and sends angle/distance readings to a Processing sketch.

## Files

- `mini_radar.ino` — Arduino UNO sketch
- `radar_processing.pde` — Processing desktop radar display
- `wiring_diagram.png` — Basic wiring reference
- `components.txt` — Parts list

## Components

See `components.txt`.

## Wiring

| Module | Module pin | Arduino UNO |
|---|---|---|
| HC-SR04 | VCC | 5V |
| HC-SR04 | GND | GND |
| HC-SR04 | TRIG | D10 |
| HC-SR04 | ECHO | D11 |
| Servo | Signal (orange/yellow) | D9 |
| Servo | VCC (red) | 5V* |
| Servo | GND (brown/black) | GND |

*For a small unloaded micro servo, the UNO 5V supply may work for a basic demo.
If the board resets, the servo jitters, or the servo draws too much current,
use a suitable regulated 5V supply for the servo. Connect that supply's GND
to Arduino GND. Do not connect an external supply's 5V rail to the UNO 5V pin
while the UNO is also USB-powered unless the power arrangement is designed
for that. Check the servo's voltage/current requirements.

## Arduino setup

1. Open `mini_radar.ino` in Arduino IDE.
2. Select **Arduino UNO** and the correct COM port.
3. Upload the sketch.
4. Close Arduino IDE Serial Monitor before starting Processing (the serial port
   normally cannot be used by both programs at once).

## Processing setup

1. Install Processing from its official website.
2. Open `radar_processing.pde` in Processing.
3. Connect the UNO by USB.
4. Run the sketch.
5. If the wrong serial port is selected, check the Processing console's
   `Available serial ports` list and change `Serial.list()[0]` to the correct
   index, then run again.

Both sketches use **9600 baud**.

## How it works

The servo sweeps the HC-SR04 through 0° to 180°. At each step the Arduino
triggers an ultrasonic measurement and sends one text line in the format
`angle,distance`. Processing reads the serial data and plots the current
measurement on a semicircular radar display.

A distance of `-1` means no echo was detected. The display is limited to
200 cm; readings beyond that are not plotted.

## Important notes

- This is a recreated, standard pin arrangement because the original project
  files/pin map were lost. If your old build used different pins or a different
  servo/sensor model, update the code and wiring to match the actual hardware.
- Keep the sensor's 5V ECHO signal connected only as shown for the 5V Arduino
  UNO. Do not copy this wiring directly to a 3.3V-only microcontroller.
- The radar display runs on a computer using Processing; it is not displayed
  on the Arduino itself.
