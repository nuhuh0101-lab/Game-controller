import 'package:flutter/material.dart';
import 'package:game_controller/screens/controller_screen.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     home: ControllerScreen(),
     debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key,});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return DefaultController();
  }
}

class DefaultController extends StatefulWidget {
  const DefaultController({super.key});

  @override
  State<DefaultController> createState() => _DefaultControllerState();
}

class _DefaultControllerState extends State<DefaultController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
    );
  }
}