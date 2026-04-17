// Importa el paquete principal de Flutter con los widgets Material Desing
import 'package:flutter/material.dart';

// Importa la pantalla de Login para poder navegar hacia ella
import 'login_screen.dart';

// Definición del widget RegistroScreen
// Es StatefulWidget porque el formulario maneja estado
class RegistroScreen extends StatefulWidget {
  // Constructor constante que mejora el rendimiento
  const RegistroScreen({super.key});

  // Crea el estado asociado al widget
  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

// Clase que maneja el estado de la pantalla de registro
class _RegistroScreenState extends State<RegistroScreen> {
  // Llave global que permite validar el formulario completo
  final _formkey = GlobalKey<FormState>();

  // Controlador para capturar el correo electrónico
  final TextEditingController _emailController = TextEditingController();

  // Controlador para capturar la contraseña
  final TextEditingController _passController = TextEditingController();

  // Controlador para capturar la confirmación de la contraseña
  // El guion bajo (_) indica que es una variable privada
  final TextEditingController _confirmPassController = TextEditingController();

  // Metodo build: construye la interfaz gráfica de la pantalla
  @override
  Widget build(BuildContext context) {
    //Scaffold propociona la estructura principal de la pantalla
    return Scaffold(
      // Barra superior de la aplicación
      appBar: AppBar(title: const Text('Registro')),

      // Cuerpo de la pantalla
      body: Center(
        // Permite hacer scroll si el teclado cubre el formulario
        child: SingleChildScrollView(
          // Contenedor visual del formulario
          child: Container(
            // Ancho fijo del formulario
            width: 350,

            // Espaciado internto del contenedor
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

            // Widget Form que agrupa los campos del formulario
            child: Form(
              // Se asocia la llave para poder validar el formulario
              key: _formkey,

              // Columna que organizar los elementos verticalmente
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Título del formulario
                  const Text(
                    'Crear cuenta',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  // Espacio vertical
                  const SizedBox(height: 20),

                  // Campo de texto para el correo electrónico
                  TextFormField(
                    controller: _emailController, // Controlador asociado
                    decoration: const InputDecoration(
                      labelText: 'Correo electrónico',
                      border: OutlineInputBorder(),
                    ),

                    // Función de validación del campo
                    validator: (value) {
                      // Verifica si el campo está vacío
                      if (value == null || value.isEmpty) {
                        return 'Ingrese el correo';
                      }

                      // Verifica si el correo contiene '@'
                      if (!value.contains('@')) {
                        return 'correo inválido';
                      }

                      // Retorna null si el valor es válida
                      return null;
                    },
                  ),

                  // Espacio vertical
                  const SizedBox(height: 15),

                  // Campo de texto para la contraseña
                  TextFormField(
                    controller: _passController, // Controlador asociado
                    decoration: const InputDecoration(
                      labelText: 'Contraseña',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true, // Oculta el texto ingresado
                  ),

                  // Espacio vertical
                  const SizedBox(height: 15),

                  // Campo de texto para confirmar la contraseña
                  TextFormField(
                    controller: _confirmPassController,
                    decoration: const InputDecoration(
                      labelText: 'Confirmar contraseña',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true,

                    // Valida que ambas contraseñas coincidan
                    validator: (value) {
                      if (value != _passController.text) {
                        return 'Las contraseñas no coinciden';
                      }
                      return null;
                    },
                  ),

                  // Espacio vertical
                  const SizedBox(height: 20),

                  // Botón Registrar
                  SizedBox(
                    width: double.infinity,

                    // Botón elevado
                    child: ElevatedButton(
                      onPressed: () {
                        // Valida todos los campos del formulario
                        if (_formkey.currentState!.validate()) {
                          // Muestra mensaje de éxito
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Cuenta creada con éxito'),
                            ),
                          );
                        }
                      },
                      child: const Text('Registrar'),
                    ),
                  ),

                  // Espacio vertical
                  const SizedBox(height: 10),

                  // Botón de texto para ir a la pantalla de login
                  TextButton(
                    onPressed: () {
                      // Navega a la pantalla Login
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    child: const Text('Ingresar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
