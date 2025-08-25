import 'package:equatable/equatable.dart';

class PokemonSummary extends Equatable {
  final int id;
  final String name;
  final List<String> types;

  const PokemonSummary({
    required this.id,
    required this.name,
    required this.types,
  });

  @override
  List<Object?> get props => [id, name, types];
}

class PokemonDetail extends Equatable {
  final int id;
  final String name;
  final List<String> types;
  final Map<String, int> baseStats;

  const PokemonDetail({
    required this.id,
    required this.name,
    required this.types,
    required this.baseStats,
  });

  @override
  List<Object?> get props => [id, name, types, baseStats];
}
