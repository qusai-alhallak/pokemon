import 'package:equatable/equatable.dart';
import '../../../domain/entities/pokemon.dart';

class PokemonDetailState extends Equatable {
  final bool isLoading;
  final PokemonDetail? data;
  final String? errorMessage;

  const PokemonDetailState({
    this.isLoading = false,
    this.data,
    this.errorMessage,
  });

  PokemonDetailState copyWith({
    bool? isLoading,
    PokemonDetail? data,
    String? errorMessage,
  }) {
    return PokemonDetailState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [isLoading, data ?? '', errorMessage ?? ''];
}
