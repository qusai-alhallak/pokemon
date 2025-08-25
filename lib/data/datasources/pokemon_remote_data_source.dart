import '../../core/network/api_client.dart';
import '../models/pokemon_models.dart';

class PokemonRemoteDataSource {
  final ApiClient client;
  PokemonRemoteDataSource(this.client);

  Future<PokemonListResponse> getPokemonList({
    required int offset,
    required int limit,
  }) async {
    final json = await client.getJson(
      '/pokemon',
      query: {'limit': '$limit', 'offset': '$offset'},
    );
    return PokemonListResponse.fromJson(json);
  }

  Future<PokemonDetailDto> getPokemonDetail(int id) async {
    final json = await client.getJson('/pokemon/$id');
    return PokemonDetailDto.fromJson(json);
  }
}
