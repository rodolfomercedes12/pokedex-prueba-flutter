import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/widgets.dart';
import '../pages/pages.dart';
import '../providers/providers.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<PokemonListProvider>(context);
    final favs = prov.favoritePokemons;

    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: favs.isEmpty
          ? const Center(child: Text('No hay Pokémon favoritos'))
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, childAspectRatio: 0.8),
              itemCount: favs.length,
              itemBuilder: (_, index) {
                final p = favs[index];
                return PokemonCard(
                  pokemon: p,
                  isFavorite: true,
                  onFavoriteToggle: () => prov.toggleFavoriteLocally(p.id),
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              PokemonDetailPage(nameOrId: p.id.toString()))),
                );
              },
            ),
    );
  }
}
