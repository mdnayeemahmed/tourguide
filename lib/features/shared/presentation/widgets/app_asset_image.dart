import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';

/// A bundled photo with a placeholder when it cannot be loaded.
class AppAssetImage extends StatelessWidget {
  const AppAssetImage(
    this.path, {
    super.key,
    required this.decodeWidth,
    this.semanticLabel,
  });

  final String path;

  /// Widest size this image is drawn at, in logical pixels. Decoding at that
  /// size instead of the full photo keeps memory low while scrolling.
  final double decodeWidth;

  /// Leave null when the photo sits next to its own title.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);

    return Image.asset(
      path,
      fit: BoxFit.cover,
      cacheWidth: (decodeWidth * pixelRatio).round(),
      semanticLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
      errorBuilder: (context, _, _) => ColoredBox(
        color: context.colors.surfaceContainerHighest,
        child: Center(
          child: Icon(
            Icons.landscape_outlined,
            size: 40,
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
