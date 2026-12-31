import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../bookmarks/presentation/providers/bookmark_provider.dart';
import '../../data/models/tourist_spot.dart';

class BookmarkButton extends StatelessWidget {
  const BookmarkButton({
    super.key,
    required this.spot,
    this.onPressed,
    this.isOverPhoto = false,
  });

  final TouristSpot spot;

  /// Replaces the default add/remove action.
  final VoidCallback? onPressed;

  /// Adds a solid background so the icon stays readable on a photo.
  final bool isOverPhoto;

  @override
  Widget build(BuildContext context) {
    final isBookmarked = context.select<BookmarkProvider, bool>(
      (provider) => provider.isBookmarked(spot.id),
    );

    return IconButton(
      onPressed:
          onPressed ?? () => context.read<BookmarkProvider>().toggle(spot.id),
      tooltip: isBookmarked
          ? 'Remove ${spot.name} from bookmarks'
          : 'Bookmark ${spot.name}',
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      style: isOverPhoto
          ? IconButton.styleFrom(backgroundColor: context.colors.surface)
          : null,
      color: context.colors.primary,
      icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_outline),
    );
  }
}
