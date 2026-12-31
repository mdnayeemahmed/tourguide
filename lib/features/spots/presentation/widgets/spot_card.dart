import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/app_asset_image.dart';
import '../../data/models/tourist_spot.dart';
import '../screens/details_screen.dart';
import 'area_label.dart';
import 'bookmark_button.dart';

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
        child: Row(
          children: [
            SizedBox.square(
              dimension: 104,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Photos are wider than this square, so decode them larger.
                  AppAssetImage(spot.coverImage, decodeWidth: 200),
                  if (order case final order?)
                    Positioned(top: 8, left: 8, child: _OrderBadge(order)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: _SpotText(spot),
              ),
            ),
            BookmarkButton(spot: spot, onPressed: onBookmarkTap),
          ],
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

    return width / photoAspectRatio +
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
            AspectRatio(
              aspectRatio: photoAspectRatio,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppAssetImage(spot.coverImage, decodeWidth: 260),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: BookmarkButton(
                      spot: spot,
                      onPressed: onBookmarkTap,
                      isOverPhoto: true,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(_textPadding),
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
        AreaLabel(spot.area),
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
