import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../spots/presentation/widgets/glass_icon_button.dart';
import '../providers/bookmark_provider.dart';
import '../screens/bookmark_screen.dart';

/// Opens the Bookmark page and shows how many spots are saved.
class BookmarksButton extends StatelessWidget {
  const BookmarksButton({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.select<BookmarkProvider, int>(
      (provider) => provider.bookmarkedIds.length,
    );

    return Badge.count(
      count: count,
      isLabelVisible: count > 0,
      child: GlassIconButton(
        icon: Icons.bookmarks_outlined,
        tooltip: 'Bookmarks',
        size: 52,
        onPressed: () => Navigator.pushNamed(context, BookmarkScreen.name),
      ),
    );
  }
}
