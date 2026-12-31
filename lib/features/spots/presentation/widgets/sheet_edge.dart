import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';

/// The rounded top of the page, drawn over the bottom of an app bar so the
/// content looks like a sheet lying on the photo.
class SheetEdge extends StatelessWidget implements PreferredSizeWidget {
  const SheetEdge({super.key, this.height = defaultHeight});

  static const double defaultHeight = 20;

  final double height;

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(height)),
        // Covers the hairline that rounding to whole pixels can leave below.
        boxShadow: [
          BoxShadow(color: context.colors.surface, offset: const Offset(0, 1)),
        ],
      ),
    );
  }
}
