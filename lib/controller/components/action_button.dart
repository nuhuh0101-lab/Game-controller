import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:game_controller/controller/gamepad_control.dart';
import 'package:game_controller/controller/input_manager.dart';

class ActionButton extends ButtonComponent{
   ActionButton({
    required Vector2 position,
    required String text,
    required double textSize,
    required double size,
    required GamepadControl control,
    required InputManager inputManager,
  }) 
  
  : super(
    position: position,
    size: Vector2(size, size),

    button: CircleComponent(
      radius: size/2,
      paint: Paint()..color = Colors.blue,
    ),

    buttonDown: CircleComponent(
      radius: size/2,
      paint: Paint()..color = Colors.blueGrey,
    ),

    children: [
      TextComponent(
        text: text,
        priority: 1,
        anchor: Anchor.center,
        position: Vector2(size/2, size/2),
        textRenderer: TextPaint(
          style: TextStyle(
            color: Colors.white,
            fontSize: textSize,
            fontWeight: FontWeight.bold,
          )
        )
      )
    ],

    onPressed: () {
      inputManager.pressButton(control);
      inputManager.printJson();
    },

    onReleased: () {
      inputManager.releaseButton(control);
      inputManager.printJson();
    },
  );
}