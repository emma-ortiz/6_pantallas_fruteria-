import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/pantalla/perfil.dart';
import 'package:myapp/pantalla/sesion.dart';
import 'package:myapp/session_manager.dart';

PreferredSizeWidget buildCustomAppBar(BuildContext context) {
  final Color colorTextoOlivo = const Color(0xFF558B2F);
  final Color colorCafeFuerte = const Color(0xFF4E342E);

  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    // El título se alinea a la izquierda por defecto, así que no se necesita `centerTitle: false`.
    title: Column(
      crossAxisAlignment: CrossAxisAlignment.start, // Alinea el texto a la izquierda
      children: [
        Text(
          'Olivos Verdes',
          style: GoogleFonts.lora(
            textStyle: TextStyle(
              color: colorTextoOlivo,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          'por Emma Ortiz 6J',
          style: GoogleFonts.lora(
            textStyle: TextStyle(
              color: colorTextoOlivo,
              fontSize: 12,
            ),
          ),
        ),
      ],
    ),
    automaticallyImplyLeading: false, // Oculta el botón de regreso por defecto
    actions: [
      IconButton(
        icon: Icon(Icons.person, color: colorCafeFuerte, size: 28),
        onPressed: () {
          // Si el usuario ya inició sesión, lo lleva al perfil, si no, a la pantalla de login.
          if (SessionManager.isLoggedIn) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PerfilScreenNueva()),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          }
        },
      ),
      IconButton(
        icon: Icon(Icons.menu, color: colorCafeFuerte, size: 28),
        onPressed: () {
          // Acción del menú (puede ser un Drawer o lo que prefieras)
        },
      ),
      const SizedBox(width: 15),
    ],
  );
}
