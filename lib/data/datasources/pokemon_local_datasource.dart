import 'package:shared_preferences/shared_preferences.dart';

class PokemonLocalDataSource {
  static const String favoritesKey = 'favorite_pokemon_ids';

  Future<List<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(favoritesKey) ?? [];
    return list.map((e) => int.parse(e)).toList();
  }

  Future<void> saveFavorites(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    final strings = ids.map((e) => e.toString()).toList();
    await prefs.setStringList(favoritesKey, strings);
  }
}
