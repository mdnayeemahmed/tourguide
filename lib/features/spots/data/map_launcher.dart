import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'models/tourist_spot.dart';

/// Opens [spot] in the phone's map app, or in Google Maps on the web when no
/// map app is installed. Returns false when neither can be opened.
Future<bool> openInMaps(TouristSpot spot) async {
  final position = '${spot.latitude},${spot.longitude}';
  final label = Uri.encodeComponent(spot.name);

  return await _launch(Uri.parse('geo:$position?q=$position($label)')) ||
      await _launch(googleMapsLink(spot));
}

Uri googleMapsLink(TouristSpot spot) => Uri.https(
  'www.google.com',
  '/maps/search/',
  {'api': '1', 'query': '${spot.latitude},${spot.longitude}'},
);

Future<bool> _launch(Uri uri) async {
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on PlatformException {
    return false;
  }
}
