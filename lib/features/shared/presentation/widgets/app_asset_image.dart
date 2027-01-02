import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';

/// A bundled photo with a placeholder when it cannot be loaded.
class AppAssetImage extends StatelessWidget {
  const AppAssetImage(
    this.path, {
    super.key,
    required this.decodeWidth,
    this.semanticLabel,
    this.placeholderColor,
    this.fit = BoxFit.cover,
  });

  final String path;

  /// Widest size this image is drawn at, in logical pixels. Decoding at that
  /// size instead of the full photo keeps memory low while scrolling.
  final double decodeWidth;

  /// Leave null when the photo sits next to its own title.
  final String? semanticLabel;

  /// Shown until the photo is decoded, or when it is missing. Give a dark one
  /// when white text lies on the photo.
  final Color? placeholderColor;

  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final placeholderColor =
        this.placeholderColor ?? context.colors.surfaceContainerHighest;
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);

    return Image.asset(
      path,
      fit: fit,
      cacheWidth: (decodeWidth * pixelRatio).round(),
      semanticLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
      frameBuilder: (context, child, frame, wasLoadedAtOnce) =>
          frame != null || wasLoadedAtOnce
          ? child
          : ColoredBox(color: placeholderColor, child: child),
      errorBuilder: (context, _, _) => ColoredBox(
        color: placeholderColor,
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
