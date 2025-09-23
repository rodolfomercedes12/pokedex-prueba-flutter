import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_prueba_flutter/presentation/widgets/pokemon_card.dart';
import 'package:pokedex_prueba_flutter/domain/entities/pokemon.dart';

void main() {
  testWidgets('PokemonCard cambia favorito al tocar el icono',
      (WidgetTester tester) async {
    bool isFav = false;

    final pokemon = Pokemon(
      id: 1,
      name: 'bulbasaur',
      imageUrl:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png',
      types: ['grass', 'poison'],
      stats: {'attack': 49},
      heightMeters: 0.7,
      weightKg: 6.9,
      abilities: ['overgrow'],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PokemonCard(
            pokemon: pokemon,
            isFavorite: isFav,
            onFavoriteToggle: () {
              isFav = !isFav;
            },
            onTap: () {},
          ),
        ),
      ),
    );

    
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

   
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();

    
    isFav = true;

    
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PokemonCard(
            pokemon: pokemon,
            isFavorite: isFav,
            onFavoriteToggle: () {},
            onTap: () {},
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNothing);
  });
}
