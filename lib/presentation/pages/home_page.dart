import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../pages/pages.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController();
    _scrollController.addListener(() {
      final prov = Provider.of<PokemonListProvider>(context, listen: false);
      if (_scrollController.position.pixels >
          _scrollController.position.maxScrollExtent - 300) {
        prov.fetchMore();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final prov = Provider.of<PokemonListProvider>(context, listen: false);
      await prov.loadFavorites();
      prov.fetchInitial();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokedex'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration:
                  const InputDecoration(hintText: 'Buscar por nombre...'),
              onChanged: (v) =>
                  Provider.of<PokemonListProvider>(context, listen: false)
                      .setSearch(v),
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesPage()),
              );
            },
          ),
          PopupMenuButton<String>(
            onSelected: (v) {
              final prov =
                  Provider.of<PokemonListProvider>(context, listen: false);
              if (v == 'attack_asc') {
                prov.setSort(SortCriterion.attack, SortOrder.asc);
              } else if (v == 'attack_desc') {
                prov.setSort(SortCriterion.attack, SortOrder.desc);
              }
            },
            icon: const Icon(Icons.sort),
            color: Colors.black87,
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'attack_asc',
                child: Row(
                  children: const [
                    Icon(Icons.arrow_upward, color: Colors.white),
                    SizedBox(width: 8),
                    Text('Ataque Ascendente',
                        style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'attack_desc',
                child: Row(
                  children: const [
                    Icon(Icons.arrow_downward, color: Colors.white),
                    SizedBox(width: 8),
                    Text('Ataque Descendente',
                        style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
      body: Consumer<PokemonListProvider>(
        builder: (_, prov, __) {
          final items = prov.filteredAndSorted;
          if (prov.isLoading && items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return GridView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, childAspectRatio: 0.8),
            itemCount: items.length + (prov.isLoadingMore ? 1 : 0),
            itemBuilder: (_, index) {
              if (index >= items.length) {
                return const Center(child: CircularProgressIndicator());
              }
              final p = items[index];
              final isFav = prov.favorites.contains(p.id);
              return PokemonCard(
                pokemon: p,
                isFavorite: isFav,
                onFavoriteToggle: () {
                  prov.toggleFavoriteLocally(p.id);
                },
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            PokemonDetailPage(nameOrId: p.id.toString()))),
              );
            },
          );
        },
      ),
    );
  }
}
