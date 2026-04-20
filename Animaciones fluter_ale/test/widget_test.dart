// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_1/main.dart';

void main() {
  testWidgets('Prueba de carga de AnimacionesApp', (WidgetTester tester) async {
    // EXPLICACION DANIEL MARTINEZ SANCHEZ: Construimos nuestra nueva app principal en lugar de la vieja MyApp.
    await tester.pumpWidget(const AnimacionesApp());

    // EXPLICACION DANIEL MARTINEZ SANCHEZ: Verificamos que el título de nuestra AppBar aparezca correctamente.
    expect(find.text('Animaciones en Flutter'), findsOneWidget);

    // EXPLICACION DANIEL MARTINEZ SANCHEZ: Comprobamos que nuestros dos botones principales existan en la pantalla.
    expect(find.text('Animación Implícita'), findsOneWidget);
    expect(find.text('Animación Explícita'), findsOneWidget);
  });
}
