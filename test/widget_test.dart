import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:FILMES/main.dart';

void main() {
  testWidgets('Filmes list renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: FilmesListView(filmes: []),
    ));

    expect(find.byType(FilmesListView), findsOneWidget);
  });
}