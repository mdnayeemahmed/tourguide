import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/view_mode_provider.dart';

/// Shows both layouts side by side with the current one highlighted.
class ViewModeButton extends StatelessWidget {
  const ViewModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isGrid = context.watch<ViewModeProvider>().isGrid;

    return SegmentedButton<bool>(
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(
          value: false,
          icon: Icon(Icons.view_list),
          tooltip: 'Show as list',
        ),
        ButtonSegment(
          value: true,
          icon: Icon(Icons.grid_view),
          tooltip: 'Show as grid',
        ),
      ],
      selected: {isGrid},
      // Only called when the other layout is picked.
      onSelectionChanged: (_) => context.read<ViewModeProvider>().toggle(),
    );
  }
}
