import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/snack_bar_message.dart';
import '../../data/map_launcher.dart';
import '../../data/models/tourist_spot.dart';
import '../widgets/area_label.dart';
import '../widgets/bookmark_button.dart';
import '../widgets/photo_gallery.dart';
import '../widgets/spot_data_view.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.spotId});

  static const String name = '/details';

  final String spotId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SpotDataView(
        builder: (context, provider) {
          final spot = provider.spotById(spotId);
          if (spot == null) {
            return const SafeArea(child: Center(child: Text('Spot not found')));
          }
          return CustomScrollView(
            slivers: [
              _buildGallery(context, spot),
              SliverSafeArea(
                top: false,
                sliver: SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverToBoxAdapter(child: _SpotDetails(spot)),
                ),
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
      expandedHeight: 280,
      leading: Center(
        child: IconButton(
          onPressed: () => Navigator.maybePop(context),
          tooltip: 'Back',
          style: IconButton.styleFrom(backgroundColor: context.colors.surface),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      actions: [
        BookmarkButton(spot: spot, isOverPhoto: true),
        const SizedBox(width: 8),
      ],
      flexibleSpace: FlexibleSpaceBar(background: PhotoGallery(spot: spot)),
    );
  }
}

class _SpotDetails extends StatelessWidget {
  const _SpotDetails(this.spot);

  final TouristSpot spot;

  @override
  Widget build(BuildContext context) {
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
        Text(spot.description, style: context.textTheme.bodyLarge),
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
        if (spot.thingsToVisit.isNotEmpty) ...[
          Text('What to visit here', style: context.textTheme.titleLarge),
          for (final thing in spot.thingsToVisit)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 20,
                  color: context.colors.primary,
                ),
                Expanded(
                  child: Text(thing, style: context.textTheme.bodyLarge),
                ),
              ],
            ),
        ],
        if (spot.hasLocation)
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _openMap(context),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              icon: const Icon(Icons.map_outlined),
              label: const Text('Open in map'),
            ),
          ),
      ],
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
        Icon(icon, color: context.colors.primary),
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
