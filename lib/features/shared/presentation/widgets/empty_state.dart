import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';

/// A sliver that fills the remaining space with a message and one button.
/// It scrolls when large system text makes it taller than the screen.
class SliverEmptyState extends StatelessWidget {
  const SliverEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: context.colors.secondaryContainer,
              child: Icon(
                icon,
                size: 44,
                color: context.colors.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: context.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            Text(
              message,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            FilledButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
