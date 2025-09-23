import '../../data/models/pokemon_model.dart';

class Pokemon {
  final int id;
  final String name;
  final double heightMeters;
  final double weightKg;
  final String imageUrl;
  final List<String> types;
  final Map<String, int> stats;
  final List<String> abilities;

  Pokemon({
    required this.id,
    required this.name,
    required this.heightMeters,
    required this.weightKg,
    required this.imageUrl,
    required this.types,
    required this.stats,
    required this.abilities,
  });

  factory Pokemon.fromModel(PokemonModel m) {
    return Pokemon(
      id: m.id,
      name: m.name,
      heightMeters: m.height / 10.0, 
      weightKg: m.weight / 10.0, 
      imageUrl: m.imageUrl,
      types: m.types,
      stats: m.stats,
      abilities: m.abilities,
    );
  }
}
