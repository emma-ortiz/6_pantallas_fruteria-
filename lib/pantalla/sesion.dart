import 'package:flutter/material.dart';
import 'package:myapp/widgets/custom_app_bar.dart';
import 'package:myapp/session_manager.dart';
import 'package:myapp/pantalla/success.dart';
import 'package:myapp/pantalla/registro.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildCustomAppBar(context),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "INICIO DE SESIÓN",
                style: TextStyle(
                  fontSize: 24,
                  color: Color(0xFF5D9B5D),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Correo",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Contraseña",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF9429E),
                  ),
                  onPressed: () {
                    // Lógica simple de login: si los campos no están vacíos, se considera exitoso.
                    if (_emailController.text.isNotEmpty && _passwordController.text.isNotEmpty) {
                      SessionManager.isLoggedIn = true;
                      // Aquí podrías guardar el nombre de usuario si lo tuvieras.
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SuccessScreen()),
                      );
                    }
                  },
                  child: const Text(
                    "Continuar",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const RegisterScreen()),
                  );
                },
                child: const Text("¿No tienes cuenta? Crea una aquí"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
