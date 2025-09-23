import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'data/datasources/datasources.dart';
import 'data/repositories/repositories.dart';
import 'domain/usecases/usecases.dart';
import 'presentation/pages/pages.dart';
import 'presentation/providers/providers.dart';

void main() {
  runApp(const PokedexApp());
}

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {

    final remoteDS = PokemonRemoteDataSource(client: http.Client());
    final localDS = PokemonLocalDataSource();
    final repo = PokemonRepositoryImpl(remote: remoteDS, local: localDS);
    final getListUC = GetPokemonList(repo);

    return MultiProvider(
      providers: [
      
        Provider<PokemonRepositoryImpl>(
          create: (_) => repo,
        ),
        ChangeNotifierProvider(
          create: (_) => PokemonListProvider(getPokemonList: getListUC),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pokedex',
        theme: ThemeData(
          primarySwatch: Colors.red,
        ),
        home: const HomePage(),
      ),
    );
  }
}
