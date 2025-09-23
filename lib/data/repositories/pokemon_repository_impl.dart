import 'package:pokedex_prueba_flutter/domain/repositories/pokemon_repository.dart';

import '../../domain/entities/entities.dart';
import '../datasources/datasources.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource remote;
  final PokemonLocalDataSource local;

  PokemonRepositoryImpl({required this.remote, required this.local});

  @override
  Future<Pokemon> getPokemonDetail(String nameOrId) async {
    final model = await remote.getPokemonDetail(nameOrId);
    return Pokemon.fromModel(model);
  }

  @override
  Future<List<Pokemon>> getPokemonList({int limit = 20, int offset = 0}) async {
    final models = await remote.getPokemonList(limit: limit, offset: offset);
    return models.map((e) => Pokemon.fromModel(e)).toList();
  }

  @override
  Future<Map<String, dynamic>> getPokemonSpecies(String nameOrId) async {
    return await remote.getSpecies(nameOrId);
  }

  @override
  Future<Map<String, dynamic>> getEvolutionChainByUrl(String url) async {
    return await remote.getEvolutionChainByUrl(url);
  }
}
