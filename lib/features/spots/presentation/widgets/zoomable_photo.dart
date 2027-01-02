import 'package:material_ui/material_ui.dart';

import '../../../shared/presentation/widgets/app_asset_image.dart';

/// A whole photo that can be pinched or double-tapped to zoom.
class ZoomablePhoto extends StatefulWidget {
  const ZoomablePhoto({
    super.key,
    required this.image,
    required this.semanticLabel,
    required this.onZoomChanged,
  });

  final String image;
  final String semanticLabel;
  final ValueChanged<bool> onZoomChanged;

  @override
  State<ZoomablePhoto> createState() => _ZoomablePhotoState();
}

class _ZoomablePhotoState extends State<ZoomablePhoto> {
  static const double _doubleTapScale = 2.5;

  final TransformationController _controller = TransformationController();
  bool _isZoomed = false;
  Offset _tapPosition = Offset.zero;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_checkZoom);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _checkZoom() {
    final isZoomed = _controller.value.getMaxScaleOnAxis() > 1.01;
    if (isZoomed == _isZoomed) return;
    _isZoomed = isZoomed;
    widget.onZoomChanged(isZoomed);
  }

  void _toggleZoom() {
    // Moves the photo so the tapped point stays under the finger.
    final shift = _tapPosition * (1 - _doubleTapScale);
    _controller.value = _isZoomed
        ? Matrix4.identity()
        : (Matrix4.identity()
            ..translateByDouble(shift.dx, shift.dy, 0, 1)
            ..scaleByDouble(_doubleTapScale, _doubleTapScale, 1, 1));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTapDown: (details) => _tapPosition = details.localPosition,
      onDoubleTap: _toggleZoom,
      child: InteractiveViewer(
        transformationController: _controller,
        maxScale: 4,
        child: SizedBox.expand(
          child: AppAssetImage(
            widget.image,
            // Sharper than the screen, so zooming in shows more detail.
            decodeWidth: MediaQuery.widthOf(context) * 2,
            fit: BoxFit.contain,
            semanticLabel: widget.semanticLabel,
            placeholderColor: Colors.black,
          ),
        ),
      ),
    );
  }
}
