import 'package:flutter/material.dart';
import 'package:myapp/pantalla/success.dart';
import 'package:myapp/session_manager.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  final Color verdeLima = const Color(0xFF9E9D24);
  final Color verdeOlivo = const Color(0xFF558B2F);
  final Color magenta = const Color(0xFFC2185B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// HEADER IZQUIERDA
              const Text(
                "Olivos Verdes - Emma Ortiz 6J",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF558B2F),
                ),
              ),

              const SizedBox(height: 30),

              /// TÍTULO CENTRADO
              Center(
                child: Text(
                  'Crea tu cuenta',
                  style: TextStyle(
                    color: verdeLima,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// RECUADRO VERDE COMPLETO
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: verdeLima, // 👈 Fondo completo verde
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [

                    _buildTextField("Nombre", _nameController),
                    const SizedBox(height: 15),

                    _buildTextField("Correo", _emailController),
                    const SizedBox(height: 15),

                    _buildTextField("Contraseña", _passwordController, true),
                    const SizedBox(height: 15),

                    _buildTextField("Confirmar contraseña", _confirmPasswordController, true),
                    const SizedBox(height: 15),

                    _buildTextField("Dirección", _addressController),

                    const SizedBox(height: 30),

                    /// BOTÓN ACEPTAR
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {

                          SessionManager.nombre = _nameController.text;
                          SessionManager.direccion = _addressController.text;
                          SessionManager.isLoggedIn = true;

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SuccessScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: magenta,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Aceptar',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      [bool isPassword = false]) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white, // 👈 Campos blancos
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}