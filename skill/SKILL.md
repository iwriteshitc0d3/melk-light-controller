---
name: melk-light-control
description: Controls the MELK-OA10W Bluetooth LED light. Use this when the user wants to change colors, turn the lights on/off, or adjust the ambiance using their smart light.
---

# MELK Light Control

This skill provides a direct interface to control the MELK-OA10W LED light strip/bulb via Bluetooth Low Energy (BLE).

## Workflows

### Power Control
To turn the light on, off, or toggle it:
1. Run the `control_light.sh` script with the desired action.
   ```bash
   ./scripts/control_light.sh on
   ./scripts/control_light.sh off
   ./scripts/control_light.sh toggle
   ```

### Color Control
To set a specific color, provide the RGB values in hex (with or without `0x` prefix).
1. Map the user's color request to RGB values.
2. Run the `control_light.sh` script.
   ```bash
   # Example: Deep Indigo (4b 00 82)
   ./scripts/control_light.sh color 4b 00 82
   ```

## Reference: Color Hex Codes
- **Red**: `ff 00 00`
- **Green**: `00 ff 00`
- **Blue**: `00 00 ff`
- **Indigo**: `4b 00 82`
- **Warm White**: `ff a5 40`
- **Vaporwave Pink**: `ff 71 ce`
- **Cyan**: `00 ff ff`

## Technical Details
- **Device MAC**: `BE:28:3D:00:18:23`
- **GATT Characteristic**: `/org/bluez/hci0/dev_BE_28_3D_00_18_23/service0005/char000b`
- **Protocol**: `0x7e 0x00 [CMD] [SUB] [R] [G] [B] 0x00 0xef`
