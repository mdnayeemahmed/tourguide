import 'package:material_ui/material_ui.dart';

/// A white icon on a see-through dark circle, readable on any photo.
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 40,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      color: Colors.white,
      style: IconButton.styleFrom(
        backgroundColor: Colors.black38,
        side: const BorderSide(color: Colors.white30),
        minimumSize: Size.square(size),
        padding: EdgeInsets.zero,
        iconSize: size / 2,
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
      icon: Icon(icon),
    );
  }
}
