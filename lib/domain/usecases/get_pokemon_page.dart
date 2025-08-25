
import '../entities/pokemon.dart';
import '../repositories/pokemon_repository.dart';

class GetPokemonPage {
  final PokemonRepository repo;
  const GetPokemonPage(this.repo);

  Future<List<PokemonSummary>> call({required int offset, required int limit}) {
    return repo.getPokemonPage(offset: offset, limit: limit);
  }
}
