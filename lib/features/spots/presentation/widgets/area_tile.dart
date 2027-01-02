import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';

/// A shortcut that lists the spots of one area.
class AreaTile extends StatelessWidget {
  const AreaTile({
    super.key,
    required this.area,
    required this.spotCount,
    required this.onTap,
  });

  final String area;
  final int spotCount;
  final VoidCallback onTap;

  /// Areas come from the data file, so a new one falls back to a plain pin.
  static const Map<String, IconData> _icons = {
    'Bandarban': Icons.landscape,
    'Cox’s Bazar': Icons.beach_access,
    'Rangamati': Icons.sailing,
    'Sylhet': Icons.forest,
  };

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Column(
            spacing: 4,
            children: [
              Icon(
                _icons[area] ?? Icons.place,
                size: 32,
                color: context.colors.primary,
              ),
              Text(
                area,
                textAlign: TextAlign.center,
                style: context.textTheme.labelLarge,
              ),
              Text(
                spotCount == 1 ? '1 spot' : '$spotCount spots',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
