import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/app_asset_image.dart';
import '../../../visited/presentation/providers/visited_provider.dart';
import '../../data/models/tourist_spot.dart';
import '../screens/details_screen.dart';
import 'area_label.dart';
import 'bookmark_button.dart';

/// White space around a photo inside its card.
const double _photoInset = 8;

/// One size for the list and the grid, so switching between them reuses the
/// decoded photo instead of showing an empty box for a moment.
const double _photoDecodeWidth = 280;

/// A full-width row, used by the list view and the tour page.
class SpotListCard extends StatelessWidget {
  const SpotListCard({
    super.key,
    required this.spot,
    this.onBookmarkTap,
    this.order,
  });

  final TouristSpot spot;
  final VoidCallback? onBookmarkTap;

  /// Position in a tour, shown on the photo.
  final int? order;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => _openDetails(context, spot),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 104,
                margin: const EdgeInsets.all(_photoInset),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 104),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: AppAssetImage(
                          spot.coverImage,
                          decodeWidth: _photoDecodeWidth,
                        ),
                      ),
                      if (order case final order?)
                        Positioned(top: 8, left: 8, child: _OrderBadge(order)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,
                    children: [
                      _SpotText(spot),
                      Text(
                        spot.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: BookmarkButton(spot: spot, onPressed: onBookmarkTap),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A photo with text below, used by the grid and the What to visit row.
class SpotGridCard extends StatelessWidget {
  const SpotGridCard({super.key, required this.spot, this.onBookmarkTap});

  final TouristSpot spot;
  final VoidCallback? onBookmarkTap;

  static const double photoAspectRatio = 4 / 3;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => _openDetails(context, spot),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                _photoInset,
                _photoInset,
                _photoInset,
                0,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: photoAspectRatio,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AppAssetImage(
                        spot.coverImage,
                        decodeWidth: _photoDecodeWidth,
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: BookmarkButton(
                          spot: spot,
                          onPressed: onBookmarkTap,
                          isOverPhoto: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: _SpotText(spot),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpotText extends StatelessWidget {
  const _SpotText(this.spot);

  final TouristSpot spot;

  @override
  Widget build(BuildContext context) {
    final isVisited = context.select<VisitedProvider, bool>(
      (provider) => provider.isVisited(spot.id),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Text(
          spot.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.titleMedium,
        ),
        Row(
          spacing: 4,
          children: [
            Expanded(child: AreaLabel(spot.area)),
            if (isVisited)
              Icon(
                Icons.check_circle,
                size: 18,
                color: context.colors.primary,
                semanticLabel: 'Visited',
              ),
            if (spot.isFamous)
              const Icon(
                Icons.star,
                size: 18,
                color: AppColors.famousColor,
                semanticLabel: 'Famous',
              ),
          ],
        ),
      ],
    );
  }
}

class _OrderBadge extends StatelessWidget {
  const _OrderBadge(this.order);

  final int order;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.colors.primary,
        shape: BoxShape.circle,
      ),
      child: Text(
        '$order',
        semanticsLabel: 'Stop $order',
        textScaler: TextScaler.noScaling,
        style: context.textTheme.labelLarge?.copyWith(
          color: context.colors.onPrimary,
        ),
      ),
    );
  }
}

void _openDetails(BuildContext context, TouristSpot spot) {
  Navigator.pushNamed(context, DetailsScreen.name, arguments: spot.id);
}
