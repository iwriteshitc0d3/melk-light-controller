# MELK Light Controller

A specialized controller for the MELK-OA10W (ELK-BLEDOM/Triones protocol) Bluetooth LED floor lamp.

## Features
- Power control (On/Off/Toggle)
- RGB Color selection
- Dedicated Brightness control (0-100%)
- UV/Soft Warm Light presets

## Installation
Ensure `bluetoothctl` is installed and the device is within range.

## Usage
Run the control script:
```bash
./skill/scripts/control_light.sh color 6a 0d ff
./skill/scripts/control_light.sh brightness 80
```

## Protocol Details
This controller uses the **ELK-BLEDOM** protocol:
- **Service UUID**: `0000fff0-0000-1000-8000-00805f9b34fb`
- **Write Characteristic**: `0000fff3-0000-1000-8000-00805f9b34fb`
- **Brightness Command**: `7E 00 01 [L] 00 00 00 00 EF`
- **RGB Command**: `7E 00 05 03 [R] [G] [B] 00 EF`
