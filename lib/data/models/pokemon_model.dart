class PokemonModel {
  final int id;
  final String name;
  final int height; 
  final int weight; 
  final String imageUrl;
  final List<String> types;
  final Map<String, int> stats; 
  final List<String> abilities;

  PokemonModel({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.imageUrl,
    required this.types,
    required this.stats,
    required this.abilities,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    final image = json['sprites']?['other']?['official-artwork']
            ?['front_default'] ??
        json['sprites']?['front_default'] ??
        '';
    final types = (json['types'] as List)
        .map((t) => t['type']['name'] as String)
        .toList();
    final statsMap = <String, int>{};
    for (var s in json['stats'] as List) {
      statsMap[s['stat']['name'] as String] = s['base_stat'] as int;
    }
    final abilities = (json['abilities'] as List)
        .map((a) => a['ability']['name'] as String)
        .toList();

    return PokemonModel(
      id: json['id'] as int,
      name: json['name'] as String,
      height: json['height'] as int,
      weight: json['weight'] as int,
      imageUrl: image ?? '',
      types: types,
      stats: statsMap,
      abilities: abilities,
    );
  }
}
