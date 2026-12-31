import 'package:material_ui/material_ui.dart';

import '../features/bookmarks/presentation/screens/bookmark_screen.dart';
import '../features/spots/presentation/screens/details_screen.dart';
import '../features/spots/presentation/screens/home_screen.dart';
import '../features/spots/presentation/screens/tour_screen.dart';

abstract final class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget screen = switch (settings.name) {
      DetailsScreen.name => DetailsScreen(
        spotId: settings.arguments! as String,
      ),
      TourScreen.name => TourScreen(tourId: settings.arguments! as String),
      BookmarkScreen.name => const BookmarkScreen(),
      _ => const HomeScreen(),
    };
    return MaterialPageRoute<void>(settings: settings, builder: (_) => screen);
  }
}
