
import '../entities/pokemon.dart';
import '../repositories/pokemon_repository.dart';

class GetPokemonDetail {
  final PokemonRepository repo;
  const GetPokemonDetail(this.repo);

  Future<PokemonDetail> call(int id) {
    return repo.getPokemonDetail(id);
  }
}
