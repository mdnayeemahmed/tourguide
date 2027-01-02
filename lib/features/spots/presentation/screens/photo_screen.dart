import 'package:material_ui/material_ui.dart';

import '../../data/models/tourist_spot.dart';
import '../widgets/zoomable_photo.dart';

/// The photos of a spot on the full screen. Swipe between them, and pinch or
/// double-tap to zoom.
class PhotoScreen extends StatefulWidget {
  const PhotoScreen({super.key, required this.spot, this.initialIndex = 0});

  final TouristSpot spot;
  final int initialIndex;

  @override
  State<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends State<PhotoScreen> {
  late final PageController _controller = PageController(
    initialPage: widget.initialIndex,
  );
  late int _index = widget.initialIndex;
  bool _isZoomed = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = widget.spot.images;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('${_index + 1} of ${images.length}'),
      ),
      body: PageView.builder(
        controller: _controller,
        // While zoomed, a drag moves the photo instead of changing it.
        physics: _isZoomed ? const NeverScrollableScrollPhysics() : null,
        itemCount: images.length,
        onPageChanged: (index) => setState(() => _index = index),
        itemBuilder: (_, index) => ZoomablePhoto(
          image: images[index],
          semanticLabel:
              '${widget.spot.name}, photo ${index + 1} of ${images.length}',
          onZoomChanged: (isZoomed) => setState(() => _isZoomed = isZoomed),
        ),
      ),
    );
  }
}
