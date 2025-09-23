import 'package:flutter/material.dart';
import 'package:pokedex_prueba_flutter/core/constants.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../data/repositories/repositories.dart';
import '../providers/providers.dart';

class PokemonDetailPage extends StatelessWidget {
  final String nameOrId;
  const PokemonDetailPage({super.key, required this.nameOrId});

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<PokemonRepositoryImpl>(context, listen: false);

    return ChangeNotifierProvider(
      create: (_) => PokemonDetailProvider(repo: repo)..fetchPokemon(nameOrId),
      child: Consumer<PokemonDetailProvider>(
        builder: (context, prov, _) {
          if (prov.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (prov.pokemon == null) {
            return Scaffold(
              appBar: AppBar(),
              body: const Center(child: Text('Error cargando Pokémon')),
            );
          }

          final p = prov.pokemon!;
          final favs = Provider.of<PokemonListProvider>(context).favorites;
          final isFav = favs.contains(p.id);

          final primaryType = p.types.isNotEmpty ? p.types[0] : 'normal';
          final bgColor = typeColors[primaryType.toLowerCase()] ?? Colors.grey;

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: bgColor,
              iconTheme: const IconThemeData(
                color: Colors.white,
              ),
              title: Text(
                "#${p.id} - ${p.name.toUpperCase()}",
                style: const TextStyle(color: Colors.white), // nombre en blanco
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav
                        ? Colors.red
                        : Colors.white, // favorito visible sobre fondo
                  ),
                  onPressed: () {
                    Provider.of<PokemonListProvider>(context, listen: false)
                        .toggleFavoriteLocally(p.id);
                  },
                )
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Imagen dentro de container con color de tipo
                  Container(
                    width: double.infinity,
                    color: bgColor,
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: CachedNetworkImage(
                      imageUrl: p.imageUrl,
                      height: 200,
                      placeholder: (_, __) => const CircularProgressIndicator(),
                      errorWidget: (_, __, ___) => const Icon(Icons.error),
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    p.name.toUpperCase(),
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Altura: ${p.heightMeters} m • Peso: ${p.weightKg} kg',
                  ),
                  const SizedBox(height: 8),
                  // Tipos como chips de color
                  Wrap(
                    spacing: 8,
                    children: p.types.map((t) {
                      final color = typeColors[t.toLowerCase()] ?? Colors.grey;
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          t.toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Habilidades',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Wrap(
                    spacing: 8,
                    children:
                        p.abilities.map((a) => Chip(label: Text(a))).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Estadísticas',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  ...p.stats.entries
                      .map((e) => _statRow(e.key, e.value, bgColor)),
                  const SizedBox(height: 24),
                  Text(
                    'Cadena Evolutiva',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 140,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      scrollDirection: Axis.horizontal,
                      itemCount: prov.evolutions.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 16),
                      itemBuilder: (_, index) {
                        final evo = prov.evolutions[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PokemonDetailPage(
                                    nameOrId: evo.id.toString()),
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              CachedNetworkImage(
                                imageUrl: evo.imageUrl,
                                height: 80,
                                width: 80,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(height: 8),
                              Text("${evo.name.toUpperCase()}"),
                            ],
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _statRow(String name, int value, Color color) {
    final fraction = (value.clamp(0, 255)) / 255.0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row con nombre en negrita y valor al lado
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name.toUpperCase(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                value.toString(),
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: fraction,
            minHeight: 8,
            color: color,
            backgroundColor: color.withOpacity(0.3),
          ),
        ],
      ),
    );
  }
}
