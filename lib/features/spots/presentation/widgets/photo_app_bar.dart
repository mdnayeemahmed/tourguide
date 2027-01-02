import 'package:material_ui/material_ui.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/app_asset_image.dart';
import 'photo_card.dart';
import 'sheet_edge.dart';

/// A page header with a photo that folds away while scrolling. [bottom] stays
/// on screen.
class PhotoAppBar extends StatelessWidget {
  const PhotoAppBar({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.toolbarHeight = kToolbarHeight,
    this.bottom,
    this.isFolded = false,
  });

  final String image;
  final String title;
  final String subtitle;
  final double toolbarHeight;
  final PreferredSizeWidget? bottom;

  /// Hides the photo. Use this instead of swapping in another app bar, which
  /// would rebuild [bottom] and take the focus from a text field in it.
  final bool isFolded;

  @override
  Widget build(BuildContext context) {
    final bottomHeight =
        (bottom?.preferredSize.height ?? 0) + SheetEdge.defaultHeight;
    final textHeight = MediaQuery.textScalerOf(context).scale(96);

    return SliverAppBar(
      pinned: true,
      toolbarHeight: toolbarHeight,
      expandedHeight: isFolded
          ? toolbarHeight + bottomHeight
          : 104 + textHeight + bottomHeight,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(bottomHeight),
        child: Column(children: [?bottom, const SheetEdge()]),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Visibility(
          visible: !isFolded,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppAssetImage(
                image,
                decodeWidth: MediaQuery.widthOf(context),
                placeholderColor: AppColors.appBarColor,
              ),
              const PhotoShade(),
              Positioned(
                left: 16,
                right: 16,
                bottom: bottomHeight + 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
