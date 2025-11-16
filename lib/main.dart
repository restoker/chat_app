import 'package:chat_app/src/route.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.lime),
      initialRoute: 'login',
      routes: {'login': (_) => LoginPage(), 'register': (_) => RegisterPage()},
    );
  }
}
