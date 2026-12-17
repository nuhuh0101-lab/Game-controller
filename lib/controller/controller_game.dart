import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:game_controller/controller/components/action_button.dart';
import 'package:game_controller/controller/components/virtual_joystick.dart';

class ControllerGame extends FlameGame{
  @override

  Future<void> onLoad() async{
    await super.onLoad();

    add(
      VirtualJoystick(
        position: Vector2(180, 280)
      )
    );
    
    add(
      ActionButton(
        position: Vector2(600, 270),
        text: 'A'
      )
    );

    add(
      ActionButton(
        position: Vector2(655, 205), 
        text: 'B'
      )
    );

    add(
      ActionButton(
        position: Vector2(545, 205), 
        text: 'X'
      )
    );

    add(
      ActionButton(
        position: Vector2(600, 140), 
        text: 'Y'
      )
    );
  }
}