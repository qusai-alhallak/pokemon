import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/constants.dart';
import 'core/network/api_client.dart';
import 'core/theme.dart';
import 'data/datasources/pokemon_remote_data_source.dart';
import 'data/repositories/pokemon_repository_impl.dart';
import 'domain/repositories/pokemon_repository.dart';
import 'domain/usecases/get_pokemon_detail.dart';
import 'domain/usecases/get_pokemon_page.dart';
import 'presentation/blocs/pokemon_detail/pokemon_detail_bloc.dart';
import 'presentation/blocs/pokemon_list/pokemon_list_bloc.dart';
import 'presentation/pages/pokemon_detail_page.dart';
import 'presentation/pages/pokemon_list_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Simple dependency graph setup
  final apiClient = ApiClient(baseUrl: AppConstants.baseUrl);
  final remote = PokemonRemoteDataSource(apiClient);
  final PokemonRepository repo = PokemonRepositoryImpl(remote);

  runApp(App(repo: repo));
}

class App extends StatelessWidget {
  final PokemonRepository repo;
  const App({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => PokemonListBloc(GetPokemonPage(repo))),
        BlocProvider(create: (_) => PokemonDetailBloc(GetPokemonDetail(repo))),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Poke BLoC',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        onGenerateRoute: (settings) {
          if (settings.name == '/detail') {
            final id = settings.arguments as int;
            return MaterialPageRoute(builder: (_) => PokemonDetailPage(id: id));
          }
          return MaterialPageRoute(builder: (_) => const PokemonListPage());
        },
      ),
    );
  }
}
