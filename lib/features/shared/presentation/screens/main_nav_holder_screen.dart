import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../bookmarks/presentation/screens/bookmark_screen.dart';
import '../../../spots/presentation/screens/home_screen.dart';
import '../providers/main_nav_provider.dart';

class MainNavHolderScreen extends StatelessWidget {
  const MainNavHolderScreen({super.key});

  static const String name = '/';

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.watch<MainNavProvider>().selectedIndex;

    return Scaffold(
      // Keeps the scroll position and search text when switching tabs.
      body: IndexedStack(
        index: selectedIndex,
        children: const [HomeScreen(), BookmarkScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: context.read<MainNavProvider>().setIndex,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Bookmark',
          ),
        ],
      ),
    );
  }
}
