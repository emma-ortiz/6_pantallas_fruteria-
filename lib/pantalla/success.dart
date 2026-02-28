import 'package:flutter/material.dart';
import 'package:myapp/pantalla/menu.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: InkWell(
          onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const MenuScreen()),
              (route) => false,
            );
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [

              Text(
                "¡Bienvenido!\nInicio de sesión\nexitoso",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  color: Color.fromARGB(255, 118, 182, 58),
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 50),

              Icon(
                Icons.check,
                size: 100,
                color: Color(0xFFF9429E),
              ),

              SizedBox(height: 10),

              SizedBox(
                width: 100,
                child: Divider(
                  thickness: 4,
                  color: Color(0xFFF9429E),
                ),
              ),

              SizedBox(height: 80),

              Text(
                "Emma Ortiz 6J",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}