class PokemonListResponse {
  final int count;
  final List<PokemonListItem> results;

  PokemonListResponse({required this.count, required this.results});

  factory PokemonListResponse.fromJson(Map<String, dynamic> json) {
    return PokemonListResponse(
      count: json['count'] as int,
      results:
          (json['results'] as List<dynamic>)
              .map((e) => PokemonListItem.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }
}

class PokemonListItem {
  final String name;
  final String url;

  PokemonListItem({required this.name, required this.url});

  factory PokemonListItem.fromJson(Map<String, dynamic> json) {
    return PokemonListItem(
      name: (json['name'] as String),
      url: (json['url'] as String),
    );
  }

  int get id {
    // URL format: https://pokeapi.co/api/v2/pokemon/{id}/
    final parts = url.split('/').where((p) => p.isNotEmpty).toList();
    return int.parse(parts.last);
  }
}

class PokemonDetailDto {
  final int id;
  final String name;
  final List<String> types;
  final Map<String, int> baseStats;

  PokemonDetailDto({
    required this.id,
    required this.name,
    required this.types,
    required this.baseStats,
  });

  factory PokemonDetailDto.fromJson(Map<String, dynamic> json) {
    final types =
        (json['types'] as List<dynamic>)
            .map((t) => (t as Map<String, dynamic>)['type']['name'] as String)
            .toList();

    final statsMap = <String, int>{};
    for (final s in (json['stats'] as List<dynamic>)) {
      final stat = s as Map<String, dynamic>;
      final name = (stat['stat'] as Map<String, dynamic>)['name'] as String;
      final value = stat['base_stat'] as int;
      statsMap[name] = value;
    }

    return PokemonDetailDto(
      id: json['id'] as int,
      name: json['name'] as String,
      types: types,
      baseStats: statsMap,
    );
  }
}
