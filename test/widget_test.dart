import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_prueba_flutter/main.dart';

void main() {
  testWidgets('La app carga sin errores', (WidgetTester tester) async {
    await tester.pumpWidget(const PokedexApp());

    expect(find.byType(Scaffold), findsOneWidget);
  });
}
