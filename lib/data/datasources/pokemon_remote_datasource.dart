import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants.dart';
import '../models/models.dart';

class PokemonRemoteDataSource {
  final http.Client client;
  PokemonRemoteDataSource({required this.client});

  Future<List<PokemonModel>> getPokemonList({required int limit, required int offset}) async {
    final url = Uri.parse('$baseUrl/pokemon?limit=$limit&offset=$offset');
    final res = await client.get(url);
    if (res.statusCode != 200) throw Exception('Server error');
    final body = jsonDecode(res.body);
    final results = body['results'] as List;
    

    final futures = results.map((r) async {
      final detailRes = await client.get(Uri.parse(r['url']));
      if (detailRes.statusCode != 200) throw Exception('Detail fetch error');
      final detailJson = jsonDecode(detailRes.body);
      return PokemonModel.fromJson(detailJson);
    }).toList();
    return Future.wait(futures);
  }

  Future<PokemonModel> getPokemonDetail(String nameOrId) async {
    final url = Uri.parse('$baseUrl/pokemon/$nameOrId');
    final res = await client.get(url);
    if (res.statusCode != 200) throw Exception('Detail not found');
    final json = jsonDecode(res.body);
    return PokemonModel.fromJson(json);
  }

 
  Future<Map<String,dynamic>> getSpecies(String nameOrId) async {
    final url = Uri.parse('$baseUrl/pokemon-species/$nameOrId');
    final res = await client.get(url);
    if (res.statusCode != 200) throw Exception('Species not found');
    return jsonDecode(res.body);
  }

  Future<Map<String,dynamic>> getEvolutionChainByUrl(String url) async {
    final res = await client.get(Uri.parse(url));
    if (res.statusCode != 200) throw Exception('Evolution chain not found');
    return jsonDecode(res.body);
  }
}
