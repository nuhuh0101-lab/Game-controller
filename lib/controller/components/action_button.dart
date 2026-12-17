import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';

class ActionButton extends ButtonComponent{
   ActionButton({
    required Vector2 position,
    required String text,
  }) 
  
  : super(
    position: position,
    size: Vector2(60, 60),

    button: CircleComponent(
      radius: 30,
      paint: Paint()..color = Colors.blue,
    ),

    buttonDown: CircleComponent(
      radius: 30,
      paint: Paint()..color = Colors.blueGrey,
    ),

    children: [
      TextComponent(
        text: text,
        priority: 1,
        anchor: Anchor.center,
        position: Vector2(30, 30),
        textRenderer: TextPaint(
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          )
        )
      )
    ],

    onPressed: () {
      print('Button pressed!');
    },

    onReleased: () {
      print('Button released!');
    },
  );
}