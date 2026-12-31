import 'package:material_ui/material_ui.dart';

import '../widgets/photo_app_bar.dart';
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
      body: SpotDataView(
        builder: (context, provider) {
          final tour = provider.tourById(tourId);
          if (tour == null) {
            return const SafeArea(child: Center(child: Text('Tour not found')));
          }
          final spots = provider.spotsByIds(tour.spotIds);

          return CustomScrollView(
            slivers: [
              PhotoAppBar(
                image: tour.coverImage,
                title: tour.title,
                subtitle:
                    '${tour.durationLabel} · ${spots.length} spots in order',
              ),
              SliverSafeArea(
                top: false,
                sliver: SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  sliver: SliverList.separated(
                    itemCount: spots.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, index) =>
                        SpotListCard(spot: spots[index], order: index + 1),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
