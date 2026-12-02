import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty_app/core/database/hive_config.dart';
import 'package:rick_morty_app/core/navigation/router.dart';
import 'package:rick_morty_app/data/datasources/character_remote_data_source.dart';
import 'package:rick_morty_app/domain/repositories/character_repository.dart';
import 'package:rick_morty_app/domain/repositories/rating_repository.dart';
import 'package:rick_morty_app/presentation/states/character_provider.dart';
import 'package:rick_morty_app/presentation/states/rate_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveConfig.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          lazy: true,
          create: (context) => CharacterProvider(
            CharacterRepository(),
          ),
        ),
        ChangeNotifierProvider(
          lazy: true,
          create: (context) => RateProvider(
            RateRepository(),
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'Rick and Morty\'s app',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        routerConfig: router,
      ),
    );
  }
}
