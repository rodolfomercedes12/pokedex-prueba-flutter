import '../entities/entities.dart';

abstract class PokemonRepository {
  Future<Pokemon> getPokemonDetail(String nameOrId);

  Future<Map<String, dynamic>> getPokemonSpecies(String nameOrId);
  Future<Map<String, dynamic>> getEvolutionChainByUrl(String url);

  Future<List<Pokemon>> getPokemonList({int limit, int offset});
}
