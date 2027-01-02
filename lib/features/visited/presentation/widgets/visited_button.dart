import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/visited_provider.dart';

/// Marks a spot as visited, or takes the mark away.
class VisitedButton extends StatelessWidget {
  const VisitedButton({super.key, required this.spotId});

  final String spotId;

  @override
  Widget build(BuildContext context) {
    final isVisited = context.select<VisitedProvider, bool>(
      (provider) => provider.isVisited(spotId),
    );
    void toggle() => context.read<VisitedProvider>().toggle(spotId);

    return isVisited
        ? FilledButton.icon(
            onPressed: toggle,
            icon: const Icon(Icons.check_circle),
            label: const Text('Visited'),
          )
        : OutlinedButton.icon(
            onPressed: toggle,
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Mark as visited'),
          );
  }
}
