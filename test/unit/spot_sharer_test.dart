import 'package:flutter_test/flutter_test.dart';
import 'package:tourguide/features/spots/data/models/tourist_spot.dart';
import 'package:tourguide/features/spots/data/spot_sharer.dart';

import '../helpers/test_data.dart';

void main() {
  test('shares the details and a map link', () {
    const spot = TouristSpot(
      id: 'nilgiri',
      name: 'Nilgiri',
      area: 'Bandarban',
      description: 'A hilltop viewpoint.',
      images: ['a.jpg'],
      bestTime: 'October to March',
      latitude: 21.9,
      longitude: 92.3,
    );
    expect(
      shareText(spot),
      'Nilgiri, Bandarban\n\n'
      'A hilltop viewpoint.\n\n'
      'Best time to visit: October to March\n\n'
      'Map: https://www.google.com/maps/search/?api=1&query=21.9%2C92.3',
    );
  });

  test('leaves out what is unknown', () {
    expect(shareText(buildSpot('a', name: 'A')), 'A, Sylhet\n\nAbout a');
  });
}
