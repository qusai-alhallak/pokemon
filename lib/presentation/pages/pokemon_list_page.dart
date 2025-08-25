import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/pokemon.dart';
import '../blocs/pokemon_list/pokemon_list_bloc.dart';
import '../blocs/pokemon_list/pokemon_list_event.dart';
import '../blocs/pokemon_list/pokemon_list_state.dart';
import '../widgets/pokemon_type_chip.dart';

class PokemonListPage extends StatefulWidget {
  const PokemonListPage({super.key});

  @override
  State<PokemonListPage> createState() => _PokemonListPageState();
}

class _PokemonListPageState extends State<PokemonListPage> {
  final _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<PokemonListBloc>().add(PokemonListFetched());
    _controller.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_controller.hasClients) return;
    final threshold = 200.0;
    final position = _controller.position;
    if (position.maxScrollExtent - position.pixels <= threshold) {
      context.read<PokemonListBloc>().add(PokemonListFetched());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(
          'Pokemon',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<PokemonListBloc>().add(PokemonListRefreshed());
        },
        child: BlocConsumer<PokemonListBloc, PokemonListState>(
          listener: (context, state) {
            if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
            }
          },
          builder: (context, state) {
            if (state.items.isEmpty && state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.items.isEmpty && state.errorMessage != null) {
              return Center(
                child: ElevatedButton.icon(
                  onPressed:
                      () => context.read<PokemonListBloc>().add(
                        PokemonListFetched(),
                      ),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                  ),
                ),
              );
            }

            return ListView.builder(
              controller: _controller,
              padding: const EdgeInsets.all(12),
              itemCount:
                  state.hasReachedMax
                      ? state.items.length
                      : state.items.length + 1,
              itemBuilder: (context, index) {
                if (index >= state.items.length) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final pokemon = state.items[index];
                return _PokemonCard(pokemon: pokemon);
              },
            );
          },
        ),
      ),
    );
  }
}

class _PokemonCard extends StatelessWidget {
  final PokemonSummary pokemon;
  const _PokemonCard({required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final imageUrl =
        "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/${pokemon.id}.png";

    return GestureDetector(
      onTap:
          () =>
              Navigator.of(context).pushNamed('/detail', arguments: pokemon.id),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Hero(
                tag: pokemon.id,
                child: Image.network(
                  imageUrl,
                  height: 80,
                  width: 80,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _capitalize(pokemon.name),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children:
                          pokemon.types
                              .map((t) => PokemonTypeChip(type: t))
                              .toList(),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}
