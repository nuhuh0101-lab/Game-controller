import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:game_controller/communication/communication_manager.dart';
import 'package:game_controller/controller/components/action_button.dart';
import 'package:game_controller/controller/components/virtual_joystick.dart';
import 'package:game_controller/controller/gamepad_control.dart';
import 'package:game_controller/controller/input_manager.dart';

class ControllerGame extends FlameGame{
  final InputManager inputManager = InputManager();
  final CommunicationManager communicationManager =CommunicationManager();
  double sendTimer = 0;
  @override

  Future<void> onLoad() async{
    await super.onLoad();

    await communicationManager.connect();


    //JoyStick
    add(
      VirtualJoystick(
        position: Vector2(150, 240),
        inputManager: inputManager
      )
    );
    
    //A
    add(
      ActionButton(
        position: Vector2(600, 270),
        text: 'A',
        textSize: 24,
        size: 60,
        control: GamepadControl.a,
        inputManager: inputManager
      )
    );

    //B
    add(
      ActionButton(
        position: Vector2(655, 205), 
        text: 'B',
        textSize: 24,
        size: 60,
        control: GamepadControl.b,
        inputManager: inputManager
      )
    );

    //X
    add(
      ActionButton(
        position: Vector2(545, 205), 
        text: 'X',
        textSize: 24,
        size: 60,
        control: GamepadControl.x,
        inputManager: inputManager
      )
    );

    //Y
    add(
      ActionButton(
        position: Vector2(600, 140), 
        text: 'Y',
        textSize: 24,
        size: 60,
        control: GamepadControl.y,
        inputManager: inputManager
      )
    );

    //Start
    add(
      ActionButton(
        position: Vector2(340, 270), 
        text: 'ST',
        textSize: 20,
        size: 50,
        control: GamepadControl.start,
        inputManager: inputManager
      )
    );

    //Select
    add(
      ActionButton(
        position: Vector2(460, 270), 
        text: 'SE',
        textSize: 20,
        size: 50,
        control: GamepadControl.select,
        inputManager: inputManager
      )
    );

    add(
      ActionButton(
        position: Vector2(40, 20), 
        text: 'LT', 
        textSize: 24, 
        size: 60,
        control: GamepadControl.leftTrigger,
        inputManager: inputManager
        )
    );

    add(
      ActionButton(
        position: Vector2(100, 80), 
        text: 'LB', 
        textSize: 24, 
        size: 60,
        control: GamepadControl.leftBumper,
        inputManager: inputManager
        )
    );

    add(
      ActionButton(
        position: Vector2(700, 20), 
        text: 'RT', 
        textSize: 24, 
        size: 60,
        control: GamepadControl.rightTrigger,
        inputManager: inputManager
        )
    );

    add(
      ActionButton(
        position: Vector2(640, 80), 
        text: 'RB', 
        textSize: 24, 
        size: 60,
        control: GamepadControl.rightBumper,
        inputManager: inputManager
        )
    );

    
  }
  @override
  void update(double dt) {
    super.update(dt);

    sendTimer += dt;

    if (sendTimer >= 0.05) {
      sendTimer = 0;

      communicationManager.sendControllerState(
        inputManager.state,
      );
    }
  }
}