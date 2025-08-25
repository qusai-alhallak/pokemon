import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants.dart';
import '../../../domain/usecases/get_pokemon_page.dart';

import 'pokemon_list_event.dart';
import 'pokemon_list_state.dart';

class PokemonListBloc extends Bloc<PokemonListEvent, PokemonListState> {
  final GetPokemonPage getPokemonPage;
  int _offset = 0;
  bool _isLoadingPage = false;

  PokemonListBloc(this.getPokemonPage) : super(const PokemonListState()) {
    on<PokemonListFetched>(_onFetched);
    on<PokemonListRefreshed>(_onRefreshed);
  }

  Future<void> _onFetched(
    PokemonListFetched event,
    Emitter<PokemonListState> emit,
  ) async {
    if (state.hasReachedMax || _isLoadingPage) return;
    _isLoadingPage = true;
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final items = await getPokemonPage(
        offset: _offset,
        limit: AppConstants.pageSize,
      );
      final reachedMax = items.isEmpty;
      _offset += items.length;

      emit(
        state.copyWith(
          items: List.of(state.items)..addAll(items),
          isLoading: false,
          hasReachedMax: reachedMax,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } finally {
      _isLoadingPage = false;
    }
  }

  Future<void> _onRefreshed(
    PokemonListRefreshed event,
    Emitter<PokemonListState> emit,
  ) async {
    if (state.isRefreshing) return;
    emit(
      state.copyWith(
        isRefreshing: true,
        errorMessage: null,
        hasReachedMax: false,
      ),
    );
    _offset = 0;
    try {
      final items = await getPokemonPage(
        offset: 0,
        limit: AppConstants.pageSize,
      );
      _offset = items.length;
      emit(
        state.copyWith(items: items, isRefreshing: false, errorMessage: null),
      );
    } catch (e) {
      emit(state.copyWith(isRefreshing: false, errorMessage: e.toString()));
    }
  }
}
