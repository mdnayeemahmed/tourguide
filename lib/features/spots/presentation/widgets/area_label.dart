import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';

class AreaLabel extends StatelessWidget {
  const AreaLabel(this.area, {super.key});

  final String area;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      children: [
        Icon(
          Icons.location_on_outlined,
          size: 16,
          color: context.colors.onSurfaceVariant,
        ),
        Expanded(
          child: Text(
            area,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
