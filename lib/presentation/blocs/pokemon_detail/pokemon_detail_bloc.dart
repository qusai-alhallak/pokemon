import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_pokemon_detail.dart';
import 'pokemon_detail_event.dart';
import 'pokemon_detail_state.dart';

class PokemonDetailBloc extends Bloc<PokemonDetailEvent, PokemonDetailState> {
  final GetPokemonDetail getPokemonDetail;

  PokemonDetailBloc(this.getPokemonDetail) : super(const PokemonDetailState()) {
    on<PokemonDetailRequested>(_onRequested);
  }

  Future<void> _onRequested(
    PokemonDetailRequested event,
    Emitter<PokemonDetailState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final detail = await getPokemonDetail(event.id);
      emit(state.copyWith(isLoading: false, data: detail, errorMessage: null));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
