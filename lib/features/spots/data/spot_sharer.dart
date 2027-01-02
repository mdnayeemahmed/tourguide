import 'package:share_plus/share_plus.dart';

import 'map_launcher.dart';
import 'models/tourist_spot.dart';

/// Opens the phone's share sheet for [spot].
Future<void> shareSpot(TouristSpot spot) => SharePlus.instance.share(
  ShareParams(text: shareText(spot), subject: spot.name),
);

String shareText(TouristSpot spot) => [
  '${spot.name}, ${spot.area}',
  spot.description,
  if (spot.bestTime case final text?) 'Best time to visit: $text',
  if (spot.hasLocation) 'Map: ${googleMapsLink(spot)}',
].join('\n\n');
