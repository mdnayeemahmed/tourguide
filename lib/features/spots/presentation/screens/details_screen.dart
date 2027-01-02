import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/snack_bar_message.dart';
import '../../../visited/presentation/widgets/visited_button.dart';
import '../../data/map_launcher.dart';
import '../../data/models/tourist_spot.dart';
import '../../data/spot_sharer.dart';
import '../providers/spot_provider.dart';
import '../widgets/area_label.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/glass_icon_button.dart';
import '../widgets/horizontal_card_row.dart';
import '../widgets/photo_gallery.dart';
import '../widgets/section_header.dart';
import '../widgets/sheet_edge.dart';
import '../widgets/spot_card.dart';
import '../widgets/spot_data_view.dart';
import '../widgets/thing_card.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.spotId});

  static const String name = '/details';
  static const double _sheetHeight = 28;
  static const double _edgeHeight = _sheetHeight * 2;

  final String spotId;

  @override
  Widget build(BuildContext context) {
    final spot = context.select<SpotProvider, TouristSpot?>(
      (provider) => provider.spotById(spotId),
    );

    return Scaffold(
      bottomNavigationBar: spot != null && spot.hasLocation
          ? _MapBar(spot)
          : null,
      body: SpotDataView(
        builder: (context, provider) {
          if (spot == null) {
            return const SafeArea(child: Center(child: Text('Spot not found')));
          }
          final nearbySpots = provider.spotsNear(spot);

          return CustomScrollView(
            slivers: [
              _buildGallery(context, spot),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverToBoxAdapter(child: _SpotDetails(spot)),
              ),
              if (nearbySpots.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: SectionHeader(title: 'More to visit in ${spot.area}'),
                ),
                SliverToBoxAdapter(
                  child: HorizontalCardRow(
                    cardWidth: 200,
                    children: [
                      for (final nearby in nearbySpots)
                        SpotGridCard(spot: nearby),
                    ],
                  ),
                ),
              ],
              const SliverSafeArea(
                top: false,
                sliver: SliverToBoxAdapter(child: SizedBox(height: 16)),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGallery(BuildContext context, TouristSpot spot) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 380,
      automaticallyImplyLeading: false,
      title: _FoldedTitle(spot.name),
      leading: Center(
        child: GlassIconButton(
          icon: Icons.arrow_back,
          tooltip: 'Back',
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GlassIconButton(
            icon: Icons.share_outlined,
            tooltip: 'Share',
            onPressed: () => _share(context, spot),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(_edgeHeight),
        child: SizedBox(
          height: _edgeHeight,
          child: Stack(
            children: [
              const Align(
                alignment: Alignment.bottomCenter,
                child: SheetEdge(height: _sheetHeight),
              ),
              // Half on the photo, half on the page.
              Positioned(
                right: 20,
                child: Material(
                  color: Theme.of(context).cardTheme.color,
                  elevation: 3,
                  shape: const CircleBorder(),
                  child: SizedBox.square(
                    dimension: _edgeHeight,
                    child: BookmarkButton(spot: spot),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: PhotoGallery(spot: spot, bottomInset: _sheetHeight),
      ),
    );
  }
}

Future<void> _share(BuildContext context, TouristSpot spot) async {
  try {
    await shareSpot(spot);
  } on PlatformException {
    if (context.mounted) {
      showSnackBarMessage(context, 'This spot could not be shared');
    }
  }
}

/// The spot name, shown once the photo and the title below it are scrolled away.
class _FoldedTitle extends StatelessWidget {
  const _FoldedTitle(this.name);

  final String name;

  @override
  Widget build(BuildContext context) {
    final settings = context
        .dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
    final isFolded =
        settings != null && settings.currentExtent <= settings.minExtent;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: isFolded ? Text(name) : const SizedBox.shrink(),
    );
  }
}

class _SpotDetails extends StatelessWidget {
  const _SpotDetails(this.spot);

  final TouristSpot spot;

  @override
  Widget build(BuildContext context) {
    final infoRows = [
      if (spot.bestTime case final text?)
        _InfoRow(
          icon: Icons.calendar_month_outlined,
          label: 'Best time to visit',
          text: text,
        ),
      if (spot.howToGo case final text?)
        _InfoRow(
          icon: Icons.directions_bus_outlined,
          label: 'How to get there',
          text: text,
        ),
      if (spot.entryFee case final text?)
        _InfoRow(
          icon: Icons.confirmation_number_outlined,
          label: 'Entry fee',
          text: text,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text(spot.name, style: context.textTheme.headlineSmall),
            AreaLabel(spot.area),
          ],
        ),
        VisitedButton(spotId: spot.id),
        Text('Description', style: context.textTheme.titleLarge),
        Text(
          spot.description,
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        if (infoRows.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(spacing: 16, children: infoRows),
            ),
          ),
        if (spot.thingsToVisit.isNotEmpty) ...[
          Text('What to visit here', style: context.textTheme.titleLarge),
          for (final thing in spot.thingsToVisit) ThingCard(thing: thing),
        ],
      ],
    );
  }
}

/// Stays at the bottom so the map is always one tap away.
class _MapBar extends StatelessWidget {
  const _MapBar(this.spot);

  final TouristSpot spot;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: FilledButton.icon(
          onPressed: () => _openMap(context),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
          icon: const Icon(Icons.map_outlined),
          label: const Text('Open in map'),
        ),
      ),
    );
  }

  Future<void> _openMap(BuildContext context) async {
    final isOpened = await openInMaps(spot);
    if (!isOpened && context.mounted) {
      showSnackBarMessage(context, 'No map app could be opened');
    }
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.text});

  final IconData icon;
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: context.colors.secondaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 24,
            color: context.colors.onSecondaryContainer,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text(label, style: context.textTheme.titleMedium),
              Text(text, style: context.textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
