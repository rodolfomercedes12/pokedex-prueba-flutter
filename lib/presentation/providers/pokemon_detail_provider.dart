import 'package:flutter/material.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/pokemon_repository.dart';

class PokemonDetailProvider extends ChangeNotifier {
  final PokemonRepository repo;

  Pokemon? pokemon;
  List<Pokemon> evolutions = [];
  bool isLoading = false;

  PokemonDetailProvider({required this.repo});

  Future<void> fetchPokemon(String nameOrId) async {
    isLoading = true;
    notifyListeners();

    try {
      final detail = await repo.getPokemonDetail(nameOrId);
      pokemon = detail;

      final species = await repo.getPokemonSpecies(nameOrId);
      final evoUrl = species['evolution_chain']['url'] as String;

      final evoChain = await repo.getEvolutionChainByUrl(evoUrl);
      final chain = evoChain['chain'];

      final evoNames = <String>[];
      void extractChain(dynamic node) {
        evoNames.add(node['species']['name']);
        if (node['evolves_to'] != null && node['evolves_to'].isNotEmpty) {
          for (var next in node['evolves_to']) {
            extractChain(next);
          }
        }
      }

      extractChain(chain);

      final evoList = <Pokemon>[];
      for (final name in evoNames) {
        try {
          final evoDetail = await repo.getPokemonDetail(name);
          evoList.add(evoDetail);
        } catch (_) {}
      }
      evolutions = evoList;
    } catch (e) {
      debugPrint('Error en fetchPokemon: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
