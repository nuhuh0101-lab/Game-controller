import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:game_controller/controller/input_manager.dart';

class VirtualJoystick extends JoystickComponent{

  final InputManager inputManager;

  VirtualJoystick({
    required Vector2 position,
    required this.inputManager
  }) : super(
    position: position,
    knob: CircleComponent(
      radius: 25,
      paint: Paint()..color = Colors.grey.shade200
    ),
    background: CircleComponent(
      radius: 60,
      paint: Paint()..color = Colors.grey.shade600
    ),
  );

  @override
  void update(double dt) {
    super.update(dt);

    inputManager.updateLeftStick(
      relativeDelta.x,
      relativeDelta.y,
    );
  }
}