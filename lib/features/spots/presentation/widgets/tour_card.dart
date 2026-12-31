import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/app_asset_image.dart';
import '../../data/models/tour.dart';
import '../screens/tour_screen.dart';

class TourCard extends StatelessWidget {
  const TourCard({super.key, required this.tour});

  final Tour tour;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () =>
            Navigator.pushNamed(context, TourScreen.name, arguments: tour.id),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: SizedBox.expand(
                child: AppAssetImage(tour.coverImage, decodeWidth: 280),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(tour.title, style: context.textTheme.titleMedium),
                  Text(
                    '${tour.durationLabel} · ${tour.spotIds.length} spots',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
