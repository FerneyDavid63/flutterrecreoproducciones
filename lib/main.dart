// Importa el paquete principal de Flutter con los widgedts Material Design
import 'package:flutter/material.dart';

// Importa la pantalla incial de registro
import 'package:flutterrecreoproducciones/registro_screen.dart';

// Función principal: punto de entrada de la aplicación
void main() {
  // Inicia la ejecución de la app y carga el widget principal
  runApp(const MyApp());
}

// Widget principal de la aplicación
// Es statefulwidget para poder observar el ciclo de vida
class MyApp extends StatefulWidget {
  // Constructor constante que mejora el rendimiento
  const MyApp({super.key});

  // Crea el estado asociado a este widget
  @override
  State<MyApp> createState() => _MyAppState();
}

/// ==========================================================
/// ESTADO PRINCIPAL Y CICLO DE VIDA DE LA APLICACIÓN
/// ==========================================================
class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  /// Se ejecuta una sola vez cuando la aplicación incia
  @override
  void initState() {
    super.initState();

    // Se registra el observador del ciclo de vida de la aplicación
    WidgetsBinding.instance.addObserver(this);

    // Mensaje de depuración indicando que la app fue iniciada
    debugPrint('Ciclo de vida: initState -> App iniciada');
  }

  /// Se ejecuta cuando la aplicación se destruye o se cierra
  @override
  void dispose() {
    // Se elimina el observador para evitar fugas de memoria
    WidgetsBinding.instance.removeObserver(this);

    // Mensaje de depuración indicando que la app fue cerrada
    debugPrint('Ciclo de vida: dispose -> App cerrada');

    // Llama al método dispose de la clase padre
    super.dispose();
  }

  /// Método que detecta los cambios en el ciclo de vida de la aplicación
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Se evalúa el estado actual de la apliciación
    switch (state) {
      // La aplicación está activa y visible
      case AppLifecycleState.resumed:
        debugPrint('Ciclo de vida: resumed -> App en primer plano');
        break;

      // La aplicación está en transición
      case AppLifecycleState.inactive:
        debugPrint('Ciclo de vida: inactive -> App en transición');
        break;

      // La aplicación está en segundo plano
      case AppLifecycleState.paused:
        debugPrint('Ciclo de vida: paused -> App en segundo plano');
        break;

      // La aplicación no es visible para el usuario
      case AppLifecycleState.hidden:
        debugPrint('Ciclo de vida: hidden -> App no visible');
        break;

      // La aplicación se está cerrando
      case AppLifecycleState.detached:
        debugPrint('Ciclo de vida: detached -> App cerrándose');
        break;
    }
  }

  /// Construye la interfaz gráfica principal de la aplicación
  @override
  Widget build(BuildContext context) {
    // MaterialApp configura el comportamiento gloabl de la app
    return MaterialApp(
      title: 'Ciclo de vida Flutter', // Título de la aplicación
      debugShowCheckedModeBanner: false, // Oculta el banner de debug
      // Pantalla inicial de la aplicación
      home: const RegistroScreen(),
    );
  }
}
