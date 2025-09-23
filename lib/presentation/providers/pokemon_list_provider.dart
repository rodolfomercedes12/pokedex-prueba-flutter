import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/pokemon.dart';
import '../../domain/usecases/get_pokemon_list.dart';

enum SortCriterion { none, type, attack }

enum SortOrder { asc, desc }

class PokemonListProvider extends ChangeNotifier {
  final GetPokemonList getPokemonList;

  List<Pokemon> pokemons = [];
  Set<int> favorites = {};
  bool isLoading = false;
  bool isLoadingMore = false;
  int offset = 0;
  int initialLimit = 100;
  int pageLimit = 50;
  bool hasMore = true;

  String searchQuery = '';
  SortCriterion sortCriterion = SortCriterion.none;
  SortOrder sortOrder = SortOrder.asc;

  PokemonListProvider({required this.getPokemonList});

  List<Pokemon> get favoritePokemons =>
      pokemons.where((p) => favorites.contains(p.id)).toList();

  Future<void> fetchInitial() async {
    isLoading = true;
    notifyListeners();
    try {
      offset = 0;
      final items = await getPokemonList(initialLimit, offset);

      items.sort((a, b) => a.id.compareTo(b.id));

      pokemons = items;
      offset += initialLimit;
      hasMore = items.length == initialLimit;
    } catch (e) {
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchMore() async {
    if (isLoadingMore || !hasMore) return;
    isLoadingMore = true;
    notifyListeners();
    try {
      final items = await getPokemonList(pageLimit, offset);

      items.sort((a, b) => a.id.compareTo(b.id));

      pokemons.addAll(items);
      offset += pageLimit;
      if (items.length < pageLimit) hasMore = false;
    } catch (e) {
    } finally {
      isLoadingMore = false;
      notifyListeners();
    }
  }

  void setSearch(String q) {
    searchQuery = q.toLowerCase();
    notifyListeners();
  }

  void setSort(SortCriterion c, SortOrder o) {
    sortCriterion = c;
    sortOrder = o;
    notifyListeners();
  }

  List<Pokemon> get filteredAndSorted {
    var list = pokemons
        .where((p) => p.name.toLowerCase().contains(searchQuery))
        .toList();

    if (sortCriterion == SortCriterion.type) {
      list.sort((a, b) {
        final ta = a.types.isNotEmpty ? a.types[0] : '';
        final tb = b.types.isNotEmpty ? b.types[0] : '';
        return ta.compareTo(tb);
      });
    } else if (sortCriterion == SortCriterion.attack) {
      list.sort((a, b) {
        final aa = a.stats['attack'] ?? 0;
        final bb = b.stats['attack'] ?? 0;
        return aa.compareTo(bb);
      });
    } else {
      list.sort((a, b) => a.id.compareTo(b.id));
    }

    if (sortOrder == SortOrder.desc) list = list.reversed.toList();
    return list;
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList('favorites') ?? [];
    favorites = favs.map((e) => int.parse(e)).toSet();
  }

  Future<void> toggleFavoriteLocally(int id) async {
    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList(
        'favorites', favorites.map((e) => e.toString()).toList());
  }
}
