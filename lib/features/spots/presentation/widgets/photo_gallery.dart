import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/app_asset_image.dart';
import '../../data/models/tourist_spot.dart';

class PhotoGallery extends StatefulWidget {
  const PhotoGallery({super.key, required this.spot, this.bottomInset = 0});

  final TouristSpot spot;

  /// Height covered by the page at the bottom of the photo.
  final double bottomInset;

  @override
  State<PhotoGallery> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends State<PhotoGallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final images = widget.spot.images;

    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          itemCount: images.length,
          onPageChanged: (index) => setState(() => _index = index),
          itemBuilder: (context, index) => AppAssetImage(
            images[index],
            decodeWidth: MediaQuery.widthOf(context),
            semanticLabel:
                '${widget.spot.name}, photo ${index + 1} of ${images.length}',
          ),
        ),
        // Keeps the white status bar icons readable.
        const IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.center,
                colors: [Colors.black54, Colors.transparent],
              ),
            ),
          ),
        ),
        if (images.length > 1)
          Positioned(
            left: 16,
            bottom: widget.bottomInset + 16,
            child: IgnorePointer(
              child: ExcludeSemantics(
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    color: context.colors.surface,
                    shape: const StadiumBorder(),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    child: Text(
                      '${_index + 1} / ${images.length}',
                      style: context.textTheme.labelLarge,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
