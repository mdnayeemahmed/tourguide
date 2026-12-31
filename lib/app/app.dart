import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../features/bookmarks/presentation/providers/bookmark_provider.dart';
import '../features/shared/data/repositories/preferences_repository.dart';
import '../features/shared/presentation/providers/main_nav_provider.dart';
import '../features/shared/presentation/screens/main_nav_holder_screen.dart';
import '../features/spots/data/repositories/spot_repository.dart';
import '../features/spots/presentation/providers/spot_provider.dart';
import '../features/spots/presentation/providers/view_mode_provider.dart';
import 'app_theme.dart';
import 'routes.dart';

class App extends StatelessWidget {
  const App({
    super.key,
    required this.spotRepository,
    required this.preferencesRepository,
  });

  final SpotRepository spotRepository;
  final PreferencesRepository preferencesRepository;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SpotProvider(spotRepository)..loadData(),
        ),
        ChangeNotifierProvider(
          create: (_) => BookmarkProvider(preferencesRepository)..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => ViewModeProvider(preferencesRepository)..load(),
        ),
        ChangeNotifierProvider(create: (_) => MainNavProvider()),
      ],
      child: MaterialApp(
        title: 'Tour Guide BD',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        initialRoute: MainNavHolderScreen.name,
        onGenerateRoute: Routes.onGenerateRoute,
      ),
    );
  }
}
