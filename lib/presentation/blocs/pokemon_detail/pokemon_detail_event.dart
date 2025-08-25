
import 'package:equatable/equatable.dart';

abstract class PokemonDetailEvent extends Equatable {
  const PokemonDetailEvent();
  @override
  List<Object?> get props => [];
}

class PokemonDetailRequested extends PokemonDetailEvent {
  final int id;
  const PokemonDetailRequested(this.id);

  @override
  List<Object?> get props => [id];
}
