import 'package:flutter/material.dart';
import 'package:myapp/pantalla/inicio.dart'; // Asegúrate que esta es tu pantalla de bienvenida

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Olivos Verdes',
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const WelcomeScreen(), // La aplicación comenzará aquí
      debugShowCheckedModeBanner: false,
    );
  }
}
