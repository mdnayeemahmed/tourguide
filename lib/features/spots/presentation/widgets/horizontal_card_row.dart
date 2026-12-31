import 'package:material_ui/material_ui.dart';

/// A short sideways-scrolling row of equally tall cards. The height follows the
/// content, so large system text cannot overflow it.
class HorizontalCardRow extends StatelessWidget {
  const HorizontalCardRow({
    super.key,
    required this.cardWidth,
    required this.children,
  });

  final double cardWidth;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            for (final child in children)
              SizedBox(width: cardWidth, child: child),
          ],
        ),
      ),
    );
  }
}
