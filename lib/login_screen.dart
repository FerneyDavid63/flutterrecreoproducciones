// Importa el paquete principal de Flutter que contiene los widgets Material Desing,
import 'package:flutter/material.dart';
// Importa la pantalla Home a la que se navegará después del login
import 'home_screen.dart';
// Definición del widget LoginScreen
// ES statefulWidget porque la pantalla maneja estado (texto ingresado)
class LoginScreen extends StatefulWidget {
  // Constructor constante, mejora el rendimiento 
  const LoginScreen({super.key});
  // Crea el estado asociado a este widget
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
// Clase que maneja el estado de la pantalla Login
class _LoginScreenState extends State<LoginScreen> {
  // Controlador para capturar el texto ingresado en el campo de usuario
  // El guion bajo (_) indica que es una variable privada
  final TextEditingController _userController = TextEditingController();
  // Controlador para capturar el texto ingresado en el campo contraseña
  final TextEditingController _passwordController = TextEditingController();
  // Método que valida las credenciales del usuario
  void validarUsuario() {
    // Se comparan los valores ingresados con credenciales predefinidas
    if (_userController.text == 'User@gmail.com' &&
    _passwordController.text == 'Abc123') {
      // Si las credenciales son correctas, se navega a la pantalla Home
      Navigator.push(
        context, // Contexto actual de la aplicación
        MaterialPageRoute(
          // Se construye la pantalla Home enviando el usuario como parámetro
          builder: (context) =>
              HomeScreen(usuario: _userController.text),
        ),
      );
    } else {
      // Si las credenciales son incorrectas, se muestra un mensaje emergente
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('usuario o contraseña incorrectos'), 
        ),
      );
    }
  }
  // Método build: construye la interfaz gráfica de la pantalla
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura básica de la pantalla
    return Scaffold(
      // Barra superior de la aplicación
      appBar: AppBar(title: const Text('Ingreso')),
      // Cuerpo de la pantalla
      body: Center(
        // Contenedor que envuelve el formulario 
        child: Container(
          // Ancho fijo del formulario
          width: 320,
          // Espacio interno del contenedor 
          padding: const EdgeInsets.all(20),
          // Decoración visual del contenedor
          decoration: BoxDecoration(
            color: Colors.white, // Color de fondo
            borderRadius: BorderRadius.circular(12), // Bordes redondeados
            boxShadow: const [
              BoxShadow(
                color: Colors.black12, // Sombra suave
                blurRadius: 10, // Difuminado de la sombra
                offset: Offset(0, 4), // Posición de la sombra
              ),
            ],
          ),
          // Columna para organizar los elementos verticalmente
          child: Column(
            mainAxisSize: MainAxisSize.min, // Ajusta la altura al contenido
            children: [
              // Titulo del formulario
              const Text(
                'Iniciar sesión',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}