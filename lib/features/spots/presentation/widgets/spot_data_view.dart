import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../shared/presentation/widgets/empty_state.dart';
import '../providers/spot_provider.dart';

/// Shows a loader, an error with Retry, or [builder] once the data is ready.
class SpotDataView extends StatelessWidget {
  const SpotDataView({super.key, required this.builder});

  final Widget Function(BuildContext context, SpotProvider provider) builder;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SpotProvider>();

    return switch (provider.status) {
      LoadStatus.loading => const Center(child: CircularProgressIndicator()),
      LoadStatus.error => CustomScrollView(
        slivers: [
          SliverEmptyState(
            icon: Icons.error_outline,
            title: 'Something went wrong',
            message: 'The tourist spots could not be loaded.',
            actionLabel: 'Retry',
            onAction: context.read<SpotProvider>().loadData,
          ),
        ],
      ),
      LoadStatus.ready => builder(context, provider),
    };
  }
}
