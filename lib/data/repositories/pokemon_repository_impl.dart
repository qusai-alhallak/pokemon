import 'dart:async';

import '../datasources/pokemon_remote_data_source.dart';
import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource remote;
  PokemonRepositoryImpl(this.remote);

  @override
  Future<List<PokemonSummary>> getPokemonPage({
    required int offset,
    required int limit,
  }) async {
    final list = await remote.getPokemonList(offset: offset, limit: limit);
    final items = list.results;

    const batchSize = 8;
    final summaries = <PokemonSummary>[];

    for (var i = 0; i < items.length; i += batchSize) {
      final batch = items.skip(i).take(batchSize).toList();
      final futures = batch.map((e) => remote.getPokemonDetail(e.id));
      final details = await Future.wait(futures);
      for (final d in details) {
        summaries.add(PokemonSummary(id: d.id, name: d.name, types: d.types));
      }
    }

    summaries.sort((a, b) => a.id.compareTo(b.id));
    return summaries;
  }

  @override
  Future<PokemonDetail> getPokemonDetail(int id) async {
    final dto = await remote.getPokemonDetail(id);
    return PokemonDetail(
      id: dto.id,
      name: dto.name,
      types: dto.types,
      baseStats: dto.baseStats,
    );
  }
}
