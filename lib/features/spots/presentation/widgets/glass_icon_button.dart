import 'package:material_ui/material_ui.dart';

/// A white icon on a see-through dark circle, readable on any photo.
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      color: Colors.white,
      style: IconButton.styleFrom(
        backgroundColor: Colors.black38,
        side: const BorderSide(color: Colors.white30),
        minimumSize: const Size.square(40),
        padding: EdgeInsets.zero,
        iconSize: 20,
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
      icon: Icon(icon),
    );
  }
}
