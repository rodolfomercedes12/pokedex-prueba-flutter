

import 'package:pokedex_prueba_flutter/domain/repositories/pokemon_repository.dart';

import '../entities/entities.dart';

class GetPokemonList {
  final PokemonRepository repository;
  GetPokemonList(this.repository);

  Future<List<Pokemon>> call(int limit, int offset) =>
      repository.getPokemonList(limit: limit, offset: offset);
}
