import 'package:material_ui/material_ui.dart';

import '../../data/models/tour.dart';
import '../screens/tour_screen.dart';
import 'photo_card.dart';

class TourCard extends StatelessWidget {
  const TourCard({super.key, required this.tour});

  final Tour tour;

  @override
  Widget build(BuildContext context) {
    return PhotoCard(
      image: tour.coverImage,
      minHeight: 176,
      title: tour.title,
      subtitle: '${tour.durationLabel} · ${tour.spotIds.length} spots',
      subtitleIcon: Icons.schedule,
      onTap: () =>
          Navigator.pushNamed(context, TourScreen.name, arguments: tour.id),
    );
  }
}
