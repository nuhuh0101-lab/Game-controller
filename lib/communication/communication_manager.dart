import 'dart:io';
import 'dart:convert';
import '../controller/input_manager.dart';

class CommunicationManager {
  static const String pcAddress = '192.168.29.230';
  static const int pcPort = 5000;

  RawDatagramSocket? socket;

  Future<void> connect() async {
    if (socket != null) return;

    socket = await RawDatagramSocket.bind(
      InternetAddress.anyIPv4,
      0,
    );

    print('Communication socket created!');
  }

  void sendControllerState(ControllerState state) {
    if (socket == null) return;

    final jsonMessage = jsonEncode(state.toJson());

    socket!.send(
      utf8.encode(jsonMessage),
      InternetAddress(pcAddress),
      pcPort,
    );
  }

  void disconnect() {
    socket?.close();
    socket = null;
  }
}