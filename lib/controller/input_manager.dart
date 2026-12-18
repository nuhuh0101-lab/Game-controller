import 'gamepad_control.dart';
import 'dart:convert';

class ControllerState {
  final Set<GamepadControl> pressedButtons = {};

  double leftStickX = 0;
  double leftStickY = 0;

  double rightStickX = 0;
  double rightStickY = 0;

  double leftTrigger = 0;
  double rightTrigger = 0;

  Map<String, dynamic> toJson() {
  return {
    'buttons': pressedButtons.map((button) => button.name).toList(),

    'leftStick': {
      'x': leftStickX,
      'y': leftStickY,
    },

    'leftTrigger': leftTrigger,
    'rightTrigger': rightTrigger,
  };
}
}

class InputManager {
  final ControllerState state = ControllerState();

  void pressButton(GamepadControl button) {
    state.pressedButtons.add(button);
  }

  void releaseButton(GamepadControl button) {
    state.pressedButtons.remove(button);
  }

  void updateLeftStick(double x, double y) {
    state.leftStickX = x;
    state.leftStickY = y;
  }

  void updateRightStick(double x, double y) {
    state.rightStickX = x;
    state.rightStickY = y;
  }

  void updateLeftTrigger(double value) {
    state.leftTrigger = value;
  }

  void updateRightTrigger(double value) {
    state.rightTrigger = value;
  }

  void printJson() {
  print(jsonEncode(state.toJson()));
  }

}