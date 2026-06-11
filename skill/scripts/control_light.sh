#!/bin/bash

# MELK-OA10W LED Light Controller
# MAC: BE:28:3D:00:18:23
# GATT Characteristic: /org/bluez/hci0/dev_BE_28_3D_00_18_23/service0005/char000b

DEVICE="BE:28:3D:00:18:23"
CHAR="/org/bluez/hci0/dev_BE_28_3D_00_18_23/service0005/char000b"

function ensure_connected() {
    CONNECTED=$(bluetoothctl info "$DEVICE" | grep "Connected: yes")
    if [ -z "$CONNECTED" ]; then
        echo "Connecting to $DEVICE..."
        bluetoothctl connect "$DEVICE" > /dev/null 2>&1
        sleep 1
    fi
}

function send_command() {
    local cmd="$1"
    ensure_connected
    printf "menu gatt\nselect-attribute $CHAR\nwrite \"$cmd\"\nback\nquit\n" | bluetoothctl > /dev/null 2>&1
}

case "$1" in
    on|toggle)
        # Power Toggle/On
        send_command "0x7e 0x00 0x04 0x01 0x00 0x00 0x00 0x00 0xef"
        echo "Light toggled/turned on."
        ;;
    off)
        # Power Off (often 0x00 in the power byte)
        send_command "0x7e 0x00 0x04 0x00 0x00 0x00 0x00 0x00 0xef"
        echo "Light turned off."
        ;;
    color)
        # RGB Color: Expects 3 hex bytes (e.g., ff 00 00)
        R="${2:-00}"
        G="${3:-00}"
        B="${4:-00}"
        # Ensure 0x prefix
        [[ $R != 0x* ]] && R="0x$R"
        [[ $G != 0x* ]] && G="0x$G"
        [[ $B != 0x* ]] && B="0x$B"
        
        send_command "0x7e 0x00 0x05 0x03 $R $G $B 0x00 0xef"
        echo "Color set to $R $G $B."
        ;;
    brightness)
        # Brightness: Expects a value 0-100
        BRIGHT="$2"
        # Convert to hex if it's decimal
        if [[ "$BRIGHT" =~ ^[0-9]+$ ]]; then
            BRIGHT_HEX=$(printf '0x%02x' "$BRIGHT")
        else
            BRIGHT_HEX="$BRIGHT"
            [[ $BRIGHT_HEX != 0x* ]] && BRIGHT_HEX="0x$BRIGHT_HEX"
        fi
        send_command "0x7e 0x00 0x01 $BRIGHT_HEX 0x00 0x00 0x00 0x00 0xef"
        echo "Brightness set to $BRIGHT ($BRIGHT_HEX)."
        ;;
    *)
        echo "Usage: $0 {on|off|toggle|color R G B|brightness 0-100}"
        exit 1
        ;;
esac
