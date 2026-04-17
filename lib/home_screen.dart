import 'package:flutter/material.dart';
import 'registro_screen.dart';

class HomeScreen extends StatelessWidget {
  // Recibe el usuario desde la pantalla de login
  final String usuario;
  const HomeScreen({super.key, required this.usuario});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo negro en toda la pantalla
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black, // AppBar negro
        elevation: 0, // Sin sombra
        title: const Text('Inicio', style: TextStyle(color: Colors.white)),
        // Usuario en la esquina superior derecha
        actions: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Text(
                usuario,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ),
        ],
      ),

      body: Center(
        child: Text(
          'Bienvenido a mi app',
          style: const TextStyle(
            fontFamily: 'Arial', // Fuente Arial
            fontSize: 24, // Tamaño de letra
            color: Colors.yellow, // Texto amarillo
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),

      // Botón salir
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow,
        child: const Text('Salir', style: TextStyle(color: Colors.black)),
        onPressed: () {
          // Regresa a la pantalla de registro
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const RegistroScreen()),
            (route) => false,
          );
        },
      ),
    );
  }
}
