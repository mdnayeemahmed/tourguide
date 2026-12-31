import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';

/// The rounded top of the page, drawn over the bottom of an app bar so the
/// content looks like a sheet lying on the photo.
class SheetEdge extends StatelessWidget implements PreferredSizeWidget {
  const SheetEdge({super.key});

  static const double height = 28;

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(height)),
        // Covers the hairline that rounding to whole pixels can leave below.
        boxShadow: [
          BoxShadow(color: context.colors.surface, offset: const Offset(0, 1)),
        ],
      ),
    );
  }
}
