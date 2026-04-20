import 'package:flutter/material.dart'; 
// Importa los componentes básicos de interfaz de Flutter.

import 'Animaciones/Implicitas_screen/implicita_animation_example.dart';
import 'Animaciones/Explicitas_screen/explicita_animation_example.dart';

void main() {
  // Punto inicial de la aplicación.
  runApp(
    const AnimacionesApp(),
  ); 
  // Ejecuta el widget principal en pantalla.
}

class AnimacionesApp extends StatelessWidget {
  // Widget raíz sin estado (no cambia dinámicamente).
  const AnimacionesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Configuración general de la app (tema, rutas, etc).
      title: 'Demo de Animaciones',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ), 
      // Define el color principal del diseño.
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false, 
      // Oculta la etiqueta de debug.
    );
  }
}

class HomeScreen extends StatelessWidget {
  // Pantalla principal con las opciones.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animaciones en Flutter')),
      body: Center(
        child: Column(
          // Organiza los elementos en vertical.
          mainAxisAlignment: MainAxisAlignment.center, 
          // Centra los elementos en la pantalla.
          children: [
            ElevatedButton(
              child: const Text('Animación Implícita'),
              onPressed: () {
                Navigator.push(
                  // Navega a la pantalla de animación implícita.
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ImplicitaAnimationExample(),
                  ),
                );
              },
            ),
            const SizedBox(
              height: 20,
            ), 
            // Espacio entre botones.
            ElevatedButton(
              child: const Text('Animación Explícita'),
              onPressed: () {
                Navigator.push(
                  // Abre la pantalla de animación explícita.
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ExplicitAnimationScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}