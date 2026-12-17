import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';

class VirtualJoystick extends JoystickComponent{
  VirtualJoystick({
    required Vector2 position,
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


}