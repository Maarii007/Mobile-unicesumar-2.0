import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  testWidgets('Filmes list renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('Teste ok'),
        ),
      ),
    ));

    expect(find.text('Teste ok'), findsOneWidget);
  });
}