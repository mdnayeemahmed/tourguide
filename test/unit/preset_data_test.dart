import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tourguide/features/spots/data/models/tourist_spot.dart';
import 'package:tourguide/features/spots/data/repositories/spot_repository.dart';

/// Guards the JSON files, where a typo would otherwise only show up on screen.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final repository = SpotRepository();

  test('ships 10 spots in 4 areas and 3 tours', () async {
    final spots = await repository.getSpots();
    expect(spots, hasLength(10));
    expect({for (final spot in spots) spot.id}, hasLength(10));
    expect({for (final spot in spots) spot.area}, hasLength(4));
    expect(spots.where((spot) => spot.isFeatured), hasLength(4));
    expect(await repository.getTours(), hasLength(3));
  });

  test('every tour stop exists', () async {
    final ids = {for (final spot in await repository.getSpots()) spot.id};
    for (final tour in await repository.getTours()) {
      expect(ids, containsAll(tour.spotIds), reason: tour.id);
    }
  });

  test('every spot has things to visit, each with a description', () async {
    for (final spot in await repository.getSpots()) {
      expect(spot.thingsToVisit, isNotEmpty, reason: spot.id);
      for (final thing in spot.thingsToVisit) {
        expect(thing.name.trim(), isNotEmpty, reason: spot.id);
        expect(thing.description.trim(), isNotEmpty, reason: thing.name);
      }
    }
  });

  test('every photo exists and is at most 300 KB', () async {
    final paths = [
      for (final spot in await repository.getSpots()) ...[
        ...spot.images,
        for (final thing in spot.thingsToVisit) thing.image,
      ],
      for (final tour in await repository.getTours()) tour.coverImage,
    ];
    for (final path in paths) {
      final file = File(path);
      expect(file.existsSync(), isTrue, reason: path);
      expect(file.lengthSync(), lessThanOrEqualTo(300 * 1024), reason: path);
    }
  });

  group('TouristSpot.fromJson', () {
    final required = {
      'id': 'a',
      'name': 'A',
      'area': 'Sylhet',
      'description': 'About A',
      'images': ['a.jpg'],
    };

    test('treats missing and blank optional fields as empty', () {
      final spot = TouristSpot.fromJson({...required, 'bestTime': '  '});
      expect(spot.bestTime, isNull);
      expect(spot.entryFee, isNull);
      expect(spot.thingsToVisit, isEmpty);
      expect(spot.hasLocation, isFalse);
    });

    test('rejects a spot without photos', () {
      expect(
        () => TouristSpot.fromJson({...required, 'images': <String>[]}),
        throwsFormatException,
      );
    });
  });
}
