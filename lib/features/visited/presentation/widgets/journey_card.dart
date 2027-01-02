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
                _ProgressRing(
                  value: spots.isEmpty ? 0 : visited / spots.length,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        '$visited of ${spots.length} spots visited',
                        style: context.textTheme.titleMedium,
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

class _ProgressRing extends StatelessWidget {
  const _ProgressRing({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: 52,
        child: TweenAnimationBuilder(
          tween: Tween<double>(end: value),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
          builder: (_, value, child) => Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: value,
                strokeWidth: 6,
                strokeCap: StrokeCap.round,
                backgroundColor: context.colors.secondaryContainer,
              ),
              child!,
            ],
          ),
          child: Icon(Icons.hiking, color: context.colors.primary),
        ),
      ),
    );
  }
}
