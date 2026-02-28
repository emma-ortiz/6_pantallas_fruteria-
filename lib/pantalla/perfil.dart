import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/session_manager.dart';
import 'package:myapp/pantalla/inicio.dart';

class PerfilScreenNueva extends StatelessWidget {
  const PerfilScreenNueva({super.key});

  final Color colorMagenta = const Color(0xFFC2185B);
  final Color colorVerdeLima = const Color(0xFF9E9D24);
  final Color colorGrisIconoGrande = const Color(0xFF9E9E9E);

  @override
  Widget build(BuildContext context) {
    // Se obtienen los datos del usuario de forma segura, con valores por defecto
    final String nombreUsuario = SessionManager.nombre ?? "Usuario";
    final String direccionUsuario = SessionManager.direccion ?? "No especificada";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Perfil',
          style: TextStyle(
            color: colorVerdeLima,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: colorVerdeLima), // Color para el botón de regreso
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// FOTO + NOMBRE
            Icon(Icons.person, size: 110, color: colorGrisIconoGrande),
            const SizedBox(height: 10),
            Text(
              nombreUsuario,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 30),

            /// RECUADRO INFORMACIÓN
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                border: Border.all(color: colorMagenta, width: 3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nombre: $nombreUsuario',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Dirección: $direccionUsuario',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Total de pedidos: 1', // Dato de ejemplo
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// BOTÓN GUARDAR (decorativo)
            SizedBox(
              width: 220,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorVerdeLima,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Guardar',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// BOTÓN CERRAR SESIÓN
            SizedBox(
              width: 220,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Limpia los datos de la sesión
                  SessionManager.isLoggedIn = false;
                  SessionManager.nombre = null;
                  SessionManager.direccion = null;

                  // Navega a la pantalla de inicio y elimina el historial de navegación
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorMagenta,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Cerrar Sesión',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
