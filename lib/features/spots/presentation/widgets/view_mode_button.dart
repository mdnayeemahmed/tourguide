import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/view_mode_provider.dart';

class ViewModeButton extends StatelessWidget {
  const ViewModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isGrid = context.watch<ViewModeProvider>().isGrid;

    return IconButton(
      onPressed: context.read<ViewModeProvider>().toggle,
      tooltip: isGrid ? 'Show as list' : 'Show as grid',
      icon: Icon(isGrid ? Icons.view_list_outlined : Icons.grid_view_outlined),
    );
  }
}
