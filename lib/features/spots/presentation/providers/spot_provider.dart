import 'package:flutter/foundation.dart';

import '../../data/models/tour.dart';
import '../../data/models/tourist_spot.dart';
import '../../data/repositories/spot_repository.dart';

enum LoadStatus { loading, ready, error }

class SpotProvider extends ChangeNotifier {
  SpotProvider(this._repository);

  final SpotRepository _repository;

  LoadStatus _status = LoadStatus.loading;
  List<TouristSpot> _spots = const [];
  List<Tour> _tours = const [];
  List<TouristSpot> _results = const [];
  Map<String, TouristSpot> _spotsById = const {};
  String _searchText = '';

  LoadStatus get status => _status;

  List<TouristSpot> get spots => _spots;

  List<Tour> get tours => _tours;

  String get searchText => _searchText;

  bool get isSearching => _normalize(_searchText).isNotEmpty;

  /// Spots matching the search, famous ones first. All spots when the search
  /// is empty.
  List<TouristSpot> get results => _results;

  List<TouristSpot> get featuredSpots =>
      _spots.where((spot) => spot.isFeatured).toList();

  /// Each area with its number of spots, in file order.
  Map<String, int> get areaCounts {
    final counts = <String, int>{};
    for (final spot in _spots) {
      counts.update(spot.area, (count) => count + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  Future<void> loadData() async {
    _status = LoadStatus.loading;
    notifyListeners();

    try {
      final (spots, tours) = await (
        _repository.getSpots(),
        _repository.getTours(),
      ).wait;
      _spots = List.unmodifiable(spots);
      _tours = List.unmodifiable(tours);
      _spotsById = {for (final spot in spots) spot.id: spot};
      _results = _filter();
      _status = LoadStatus.ready;
    } catch (error, stackTrace) {
      // Broken JSON surfaces as an Error as well as an Exception, and both
      // must end on the Retry screen.
      debugPrint('Could not load the spots: $error\n$stackTrace');
      _status = LoadStatus.error;
    }
    notifyListeners();
  }

  void search(String text) {
    if (text == _searchText) return;
    _searchText = text;
    _results = _filter();
    notifyListeners();
  }

  void clearSearch() => search('');

  TouristSpot? spotById(String id) => _spotsById[id];

  Tour? tourById(String id) {
    for (final tour in _tours) {
      if (tour.id == id) return tour;
    }
    return null;
  }

  /// Looks up [ids] in the given order, skipping any that no longer exist.
  List<TouristSpot> spotsByIds(Iterable<String> ids) =>
      ids.map(spotById).nonNulls.toList();

  /// The other spots in the same area, famous ones first.
  List<TouristSpot> spotsNear(TouristSpot spot) => _famousFirst(
    _spots.where((other) => other.area == spot.area && other.id != spot.id),
  );

  List<TouristSpot> _filter() {
    final query = _normalize(_searchText);
    if (query.isEmpty) return _spots;

    final matches = _spots.where(
      (spot) => [
        spot.name,
        spot.area,
        ...spot.aliases,
      ].any((text) => _normalize(text).contains(query)),
    );
    return _famousFirst(matches);
  }

  /// Two passes rather than List.sort, which does not keep the original order
  /// of equal items.
  static List<TouristSpot> _famousFirst(Iterable<TouristSpot> spots) => [
    ...spots.where((spot) => spot.isFamous),
    ...spots.where((spot) => !spot.isFamous),
  ];

  static final RegExp _ignored = RegExp(r'[\s\p{P}\p{S}]', unicode: true);

  /// Ignores case, spaces and punctuation, so "coxs bazar" finds "Cox’s Bazar".
  static String _normalize(String text) =>
      text.toLowerCase().replaceAll(_ignored, '');
}
