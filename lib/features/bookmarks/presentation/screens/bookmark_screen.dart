import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../shared/presentation/widgets/empty_state.dart';
import '../../../shared/presentation/widgets/snack_bar_message.dart';
import '../../../spots/data/models/tourist_spot.dart';
import '../../../spots/presentation/widgets/section_header.dart';
import '../../../spots/presentation/widgets/sheet_edge.dart';
import '../../../spots/presentation/widgets/spot_data_view.dart';
import '../../../spots/presentation/widgets/spot_list_grid.dart';
import '../../../spots/presentation/widgets/view_mode_button.dart';
import '../providers/bookmark_provider.dart';

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  static const String name = '/bookmarks';

  @override
  Widget build(BuildContext context) {
    final bookmarkedIds = context.watch<BookmarkProvider>().bookmarkedIds;

    return Scaffold(
      body: SpotDataView(
        builder: (context, provider) {
          final spots = provider.spotsByIds(bookmarkedIds);

          return CustomScrollView(
            slivers: [
              const SliverAppBar(
                pinned: true,
                title: Text('Bookmarks'),
                bottom: SheetEdge(),
              ),
              if (spots.isEmpty)
                SliverEmptyState(
                  icon: Icons.bookmark_outline,
                  title: 'No bookmarks yet',
                  message: 'Tap the bookmark icon on a spot to save it here.',
                  actionLabel: 'Back to Home',
                  onAction: () => Navigator.maybePop(context),
                )
              else ...[
                SliverToBoxAdapter(
                  child: SectionHeader(
                    title: spots.length == 1
                        ? '1 saved spot'
                        : '${spots.length} saved spots',
                    trailing: const ViewModeButton(),
                    isFirst: true,
                  ),
                ),
                SpotListGrid(
                  spots: spots,
                  onBookmarkTap: (spot) => _removeWithUndo(context, spot),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  void _removeWithUndo(BuildContext context, TouristSpot spot) {
    // Read now: this screen may be gone by the time Undo is tapped.
    final provider = context.read<BookmarkProvider>();
    final index = provider.bookmarkedIds.indexOf(spot.id);
    provider.toggle(spot.id);

    showSnackBarMessage(
      context,
      '${spot.name} removed',
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () => provider.restore(spot.id, index),
      ),
    );
  }
}
