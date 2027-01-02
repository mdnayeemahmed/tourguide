import 'package:material_ui/material_ui.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/extensions/utils_extension.dart';
import '../../../shared/presentation/widgets/app_asset_image.dart';

/// A card filled by a photo, with white text at the bottom. It grows with the
/// user's text size.
class PhotoCard extends StatelessWidget {
  const PhotoCard({
    super.key,
    required this.image,
    required this.minHeight,
    required this.title,
    required this.subtitle,
    required this.subtitleIcon,
    required this.onTap,
  });

  final String image;
  final double minHeight;
  final String title;
  final String subtitle;
  final IconData subtitleIcon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Positioned.fill(
              child: AppAssetImage(
                image,
                decodeWidth: 400,
                placeholderColor: AppColors.appBarColor,
              ),
            ),
            const Positioned.fill(child: PhotoShade()),
            Container(
              constraints: BoxConstraints(minHeight: minHeight),
              alignment: Alignment.bottomLeft,
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    title,
                    style: context.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    spacing: 6,
                    children: [
                      Icon(subtitleIcon, size: 16, color: Colors.white),
                      Expanded(
                        child: Text(
                          subtitle,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Darkens a photo so white text on it stays readable.
class PhotoShade extends StatelessWidget {
  const PhotoShade({super.key});

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black26,
            Colors.transparent,
            Colors.black54,
            Colors.black87,
          ],
          stops: [0, 0.3, 0.65, 1],
        ),
      ),
    );
  }
}
