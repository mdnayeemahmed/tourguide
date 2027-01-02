import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../spots/data/models/tourist_spot.dart';
import '../providers/visited_provider.dart';

/// Shows how many of [spots] the user has visited.
class JourneyCard extends StatelessWidget {
  const JourneyCard({super.key, required this.spots});

  final List<TouristSpot> spots;

  String _message(int visited) {
    if (visited == 0) return 'Open a spot and mark it as visited';
    if (visited == spots.length) return 'You have seen them all!';
    return '${spots.length - visited} more to explore';
  }

  @override
  Widget build(BuildContext context) {
    final visited = context.select<VisitedProvider, int>(
      (provider) => spots.where((spot) => provider.isVisited(spot.id)).length,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: MergeSemantics(
            child: Row(
              spacing: 16,
              children: [
                Icon(Icons.hiking, size: 32, color: context.colors.primary),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        '$visited of ${spots.length} spots visited',
                        style: context.textTheme.titleMedium,
                      ),
                      Container(
                        height: 6,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          color: context.colors.secondaryContainer,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: AnimatedFractionallySizedBox(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeOut,
                          widthFactor: spots.isEmpty
                              ? 0
                              : visited / spots.length,
                          heightFactor: 1,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: context.colors.primary,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        _message(visited),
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
        ),
      ),
    );
  }
}
