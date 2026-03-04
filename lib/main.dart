import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/pantalla/inicio.dart';
import 'package:myapp/pantalla/menu.dart';
import 'package:myapp/pantalla/sesion.dart';
import 'package:myapp/pantalla/registro.dart';
import 'package:myapp/pantalla/success.dart';
import 'package:myapp/pantalla/perfil.dart';

// 1. Define el router con todas las rutas de la aplicación
final GoRouter _router = GoRouter(
  initialLocation: '/', // Ruta inicial
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/menu',
      builder: (context, state) => const MenuScreen(),
    ),
    GoRoute(
      path: '/sesion',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/registro',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/success',
      builder: (context, state) => const SuccessScreen(),
    ),
    GoRoute(
      path: '/perfil',
      builder: (context, state) => const PerfilScreenNueva(),
    ),
  ],
);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Usa MaterialApp.router para integrar GoRouter
    return MaterialApp.router(
      routerConfig: _router, // 3. Asigna la configuración del router
      title: 'Olivos Verdes',
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
