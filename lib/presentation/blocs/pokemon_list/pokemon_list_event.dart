
import 'package:equatable/equatable.dart';

abstract class PokemonListEvent extends Equatable {
  const PokemonListEvent();
  @override
  List<Object?> get props => [];
}

class PokemonListFetched extends PokemonListEvent {}

class PokemonListRefreshed extends PokemonListEvent {}
