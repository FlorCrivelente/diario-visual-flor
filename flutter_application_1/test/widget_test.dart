// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';


void main() {
  testWidgets('HomeScreen carrega corretamente', (WidgetTester tester) async {
    
 

    // Verifica se o título aparece
    expect(find.text('Mensagens'), findsOneWidget);

    // Verifica se o TextField existe
    expect(find.byType(TextField), findsOneWidget);

    // Verifica se a lista tem itens
    expect(find.text('Usuário 0'), findsOneWidget);
  });

  testWidgets('Botão incrementa valor no TextField', (WidgetTester tester) async {
 

    // Digita um número
    await tester.enterText(find.byType(TextField), '5');

    // Clica no botão +
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verifica se virou 6
    expect(find.text('6'), findsOneWidget);
  });
}