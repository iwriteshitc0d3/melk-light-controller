# Project Instructions

## Architecture
- The core logic resides in `skill/scripts/control_light.sh`.
- Communication is handled via `bluetoothctl` targeting the ELK-BLEDOM GATT characteristic.

## Workflow
- Use the `control_light.sh` script for all interactions.
- Brightness values are 0-100 decimal, converted to hex internally.
- Color values are expected as 3 hex bytes.

## LED Counting Strategy
To count LEDs using a webcam:
1. Set brightness to 5% (`./control_light.sh brightness 5`).
2. Run a blob detection script on the video input to count the distinct light points.
