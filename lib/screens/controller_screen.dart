import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:game_controller/controller/controller_game.dart';

class ControllerScreen extends StatelessWidget {
  ControllerScreen({super.key});

  final ControllerGame game = ControllerGame();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GameWidget(
          game: game)),
    );
  }
}