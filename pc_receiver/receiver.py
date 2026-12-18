
import socket
import json
import vgamepad as vg

HOST = "0.0.0.0"
PORT = 5000

gamepad = vg.VX360Gamepad()

# Map Flutter button names to Xbox buttons
button_map = {
    "a": vg.XUSB_BUTTON.XUSB_GAMEPAD_A,
    "b": vg.XUSB_BUTTON.XUSB_GAMEPAD_B,
    "x": vg.XUSB_BUTTON.XUSB_GAMEPAD_X,
    "y": vg.XUSB_BUTTON.XUSB_GAMEPAD_Y,
    "leftBumper": vg.XUSB_BUTTON.XUSB_GAMEPAD_LEFT_SHOULDER,
    "rightBumper": vg.XUSB_BUTTON.XUSB_GAMEPAD_RIGHT_SHOULDER,
    "start": vg.XUSB_BUTTON.XUSB_GAMEPAD_START,
    "select": vg.XUSB_BUTTON.XUSB_GAMEPAD_BACK,
}

receiver = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
receiver.bind((HOST, PORT))

print(f"Virtual controller ready!")
print(f"Waiting for controller data on port {PORT}...")

try:
    while True:
        data, address = receiver.recvfrom(1024)

        controller = json.loads(data.decode("utf-8"))

        buttons = set(controller["buttons"])

        stick_x = controller["leftStick"]["x"]
        stick_y = controller["leftStick"]["y"]

        for name, button in button_map.items():
            if name in buttons:
                gamepad.press_button(button=button)
            else:
                gamepad.release_button(button=button)

        gamepad.left_trigger(
            value=255 if "leftTrigger" in buttons else 0
        )

        gamepad.right_trigger(
            value=255 if "rightTrigger" in buttons else 0
        )

        # Update left joystick
        gamepad.left_joystick_float(
            x_value_float=stick_x,
            y_value_float=-stick_y
        )

        gamepad.update()

except KeyboardInterrupt:
    print("\nStopping controller...")

finally:
    gamepad.reset()
    gamepad.update()
    receiver.close()
    print("Controller disconnected.")
