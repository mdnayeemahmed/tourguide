import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.isFirst = false,
  });

  final String title;
  final Widget? trailing;

  /// Leaves out the space that separates a section from the one above.
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, isFirst ? 0 : 12, 16, 0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(title, style: context.textTheme.titleLarge),
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}
