import time
import subprocess
import random
import os

# Configuration
SCRIPT_PATH = "/home/gemini/melk-light-controller/skill/scripts/control_light.sh"
# 320nm -> Deeper UV-Violet approximation
COLOR_START = (140, 0, 255) # 0x8c 0x00 0xff
# 512nm -> Cyan-Green
COLOR_END = (0, 255, 127)   # 0x00 0xff 0x7f

def set_color(r, g, b):
    # Convert to hex strings
    r_hex = format(int(r), '02x')
    g_hex = format(int(g), '02x')
    b_hex = format(int(b), '02x')
    subprocess.run([SCRIPT_PATH, "color", r_hex, g_hex, b_hex], capture_output=True)

def cycle():
    while True:
        cycle_duration = random.randint(50, 120)
        print(f"Starting new cycle: {cycle_duration} seconds")
        
        steps = cycle_duration * 2 # Update twice a second for smoothness
        sleep_time = cycle_duration / steps
        
        # Gradient from Start to End
        for i in range(steps + 1):
            ratio = i / steps
            r = COLOR_START[0] + (COLOR_END[0] - COLOR_START[0]) * ratio
            g = COLOR_START[1] + (COLOR_END[1] - COLOR_START[1]) * ratio
            b = COLOR_START[2] + (COLOR_END[2] - COLOR_START[2]) * ratio
            set_color(r, g, b)
            time.sleep(sleep_time)
            
        # Gradient from End back to Start
        for i in range(steps + 1):
            ratio = i / steps
            r = COLOR_END[0] + (COLOR_START[0] - COLOR_END[0]) * ratio
            g = COLOR_END[1] + (COLOR_START[1] - COLOR_END[1]) * ratio
            b = COLOR_END[2] + (COLOR_START[2] - COLOR_END[2]) * ratio
            set_color(r, g, b)
            time.sleep(sleep_time)

if __name__ == "__main__":
    print("MELK Wavelength Cycle Started (338nm - 468nm)")
    try:
        cycle()
    except KeyboardInterrupt:
        print("\nCycle stopped.")
