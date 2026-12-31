import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'features/shared/data/repositories/preferences_repository.dart';
import 'features/spots/data/repositories/spot_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    App(
      spotRepository: SpotRepository(),
      preferencesRepository: PreferencesRepository(),
    ),
  );
}
