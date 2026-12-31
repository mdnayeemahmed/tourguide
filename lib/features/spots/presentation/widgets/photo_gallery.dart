import 'package:material_ui/material_ui.dart';

import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/app_asset_image.dart';
import '../../data/models/tourist_spot.dart';

class PhotoGallery extends StatefulWidget {
  const PhotoGallery({super.key, required this.spot});

  final TouristSpot spot;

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
        if (images.length > 1)
          Positioned(
            right: 16,
            bottom: 16,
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
