import 'package:tourguide/features/shared/data/repositories/preferences_repository.dart';
import 'package:tourguide/features/spots/data/models/thing_to_visit.dart';
import 'package:tourguide/features/spots/data/models/tour.dart';
import 'package:tourguide/features/spots/data/models/tourist_spot.dart';
import 'package:tourguide/features/spots/data/repositories/spot_repository.dart';

TouristSpot buildSpot(
  String id, {
  String? name,
  String area = 'Sylhet',
  List<String> aliases = const [],
  List<ThingToVisit> thingsToVisit = const [],
  bool isFamous = false,
}) => TouristSpot(
  id: id,
  name: name ?? id,
  area: area,
  description: 'About $id',
  images: const ['assets/images/missing.jpg'],
  aliases: aliases,
  thingsToVisit: thingsToVisit,
  isFamous: isFamous,
);

class FakeSpotRepository implements SpotRepository {
  FakeSpotRepository({this.spots = const [], this.tours = const []});

  List<TouristSpot> spots;
  List<Tour> tours;
  bool shouldFail = false;

  @override
  Future<List<TouristSpot>> getSpots() async {
    if (shouldFail) throw const FormatException('Broken file');
    return spots;
  }

  @override
  Future<List<Tour>> getTours() async => tours;
}

/// Stands in for the phone's storage. Passing the same instance to a second
/// provider or app acts like closing and reopening the app.
class FakePreferencesRepository implements PreferencesRepository {
  List<String> bookmarkedIds = [];
  List<String> visitedIds = [];
  bool isGrid = false;

  @override
  Future<List<String>> getBookmarkedIds() async => [...bookmarkedIds];

  @override
  Future<void> saveBookmarkedIds(List<String> ids) async =>
      bookmarkedIds = [...ids];

  @override
  Future<List<String>> getVisitedIds() async => [...visitedIds];

  @override
  Future<void> saveVisitedIds(List<String> ids) async => visitedIds = [...ids];

  @override
  Future<bool> isGridView() async => isGrid;

  @override
  Future<void> saveIsGridView(bool isGrid) async => this.isGrid = isGrid;
}
