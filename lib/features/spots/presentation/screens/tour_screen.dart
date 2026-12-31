import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../widgets/spot_card.dart';
import '../widgets/spot_data_view.dart';

/// The spots of one tour, in visiting order.
class TourScreen extends StatelessWidget {
  const TourScreen({super.key, required this.tourId});

  static const String name = '/tour';

  final String tourId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tour')),
      body: SpotDataView(
        builder: (context, provider) {
          final tour = provider.tourById(tourId);
          if (tour == null) return const Center(child: Text('Tour not found'));
          final spots = provider.spotsByIds(tour.spotIds);

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Text(tour.title, style: context.textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                '${tour.durationLabel} · ${spots.length} spots in visiting order',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              for (final (index, spot) in spots.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SpotListCard(spot: spot, order: index + 1),
                ),
            ],
          );
        },
      ),
    );
  }
}
