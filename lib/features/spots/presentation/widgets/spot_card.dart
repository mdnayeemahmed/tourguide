import 'package:material_ui/material_ui.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/app_asset_image.dart';
import '../../data/models/tourist_spot.dart';
import '../screens/details_screen.dart';
import 'area_label.dart';
import 'bookmark_button.dart';

/// White space around a photo inside its card.
const double _photoInset = 8;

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
                      // Photos are wider than this box, so decode them larger.
                      Positioned.fill(
                        child: AppAssetImage(spot.coverImage, decodeWidth: 220),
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
  static const double _textPadding = 12;

  /// Height for a card of [width], allowing for the user's text size.
  static double heightFor(BuildContext context, double width) {
    final scaler = MediaQuery.textScalerOf(context);
    double lineHeight(TextStyle? style) =>
        scaler.scale(style?.fontSize ?? 14) * (style?.height ?? 1.5);

    return _photoInset +
        (width - _photoInset * 2) / photoAspectRatio +
        _textPadding * 2 +
        lineHeight(context.textTheme.titleMedium) * _SpotText.nameMaxLines +
        _SpotText.gap +
        lineHeight(context.textTheme.bodyMedium) +
        4;
  }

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
                      AppAssetImage(spot.coverImage, decodeWidth: 280),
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
            // Centred, since the card leaves room for a two-line name.
            Expanded(
              child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.all(_textPadding),
                child: _SpotText(spot),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpotText extends StatelessWidget {
  const _SpotText(this.spot);

  static const int nameMaxLines = 2;
  static const double gap = 4;

  final TouristSpot spot;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: gap,
      children: [
        Text(
          spot.name,
          maxLines: nameMaxLines,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.titleMedium,
        ),
        Row(
          children: [
            Expanded(child: AreaLabel(spot.area)),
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
