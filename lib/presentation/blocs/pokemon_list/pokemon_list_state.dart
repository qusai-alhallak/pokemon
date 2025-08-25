import 'package:equatable/equatable.dart';
import '../../../domain/entities/pokemon.dart';

class PokemonListState extends Equatable {
  final List<PokemonSummary> items;
  final bool isLoading;
  final bool isRefreshing;
  final bool hasReachedMax;
  final String? errorMessage;

  const PokemonListState({
    this.items = const [],
    this.isLoading = false,
    this.isRefreshing = false,
    this.hasReachedMax = false,
    this.errorMessage,
  });

  PokemonListState copyWith({
    List<PokemonSummary>? items,
    bool? isLoading,
    bool? isRefreshing,
    bool? hasReachedMax,
    String? errorMessage,
  }) {
    return PokemonListState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    items,
    isLoading,
    isRefreshing,
    hasReachedMax,
    errorMessage,
  ];
}
