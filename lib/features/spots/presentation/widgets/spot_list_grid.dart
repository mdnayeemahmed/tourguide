import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../data/models/tourist_spot.dart';
import '../providers/view_mode_provider.dart';
import 'spot_card.dart';

/// A sliver showing spots as a list or a two-column grid, following the saved
/// choice. Used by both Home and Bookmark.
class SpotListGrid extends StatelessWidget {
  const SpotListGrid({super.key, required this.spots, this.onBookmarkTap});

  static const double _spacing = 12;

  final List<TouristSpot> spots;

  /// Replaces the default add/remove action of the bookmark icon.
  final void Function(TouristSpot spot)? onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    final isGrid = context.watch<ViewModeProvider>().isGrid;

    return SliverPadding(
      // Ends above the phone's navigation bar.
      padding: EdgeInsets.fromLTRB(
        16,
        8,
        16,
        24 + MediaQuery.paddingOf(context).bottom,
      ),
      sliver: isGrid ? _buildGrid() : _buildList(),
    );
  }

  Widget _buildList() {
    return SliverList.separated(
      itemCount: spots.length,
      separatorBuilder: (_, _) => const SizedBox(height: _spacing),
      itemBuilder: (_, index) => SpotListCard(
        key: ValueKey(spots[index].id),
        spot: spots[index],
        onBookmarkTap: _bookmarkTapFor(spots[index]),
      ),
    );
  }

  Widget _buildGrid() {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.crossAxisExtent - _spacing) / 2;

        return SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: _spacing,
            mainAxisSpacing: _spacing,
            mainAxisExtent: SpotGridCard.heightFor(context, cardWidth),
          ),
          itemCount: spots.length,
          itemBuilder: (_, index) => SpotGridCard(
            key: ValueKey(spots[index].id),
            spot: spots[index],
            onBookmarkTap: _bookmarkTapFor(spots[index]),
          ),
        );
      },
    );
  }

  VoidCallback? _bookmarkTapFor(TouristSpot spot) {
    final onBookmarkTap = this.onBookmarkTap;
    return onBookmarkTap == null ? null : () => onBookmarkTap(spot);
  }
}
