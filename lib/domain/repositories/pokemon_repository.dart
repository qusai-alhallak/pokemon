
import '../entities/pokemon.dart';

abstract class PokemonRepository {
  Future<List<PokemonSummary>> getPokemonPage({required int offset, required int limit});
  Future<PokemonDetail> getPokemonDetail(int id);
}
