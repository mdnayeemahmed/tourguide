import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../../app/asset_paths.dart';
import '../models/tour.dart';
import '../models/tourist_spot.dart';

/// Reads the preset content that ships inside the app.
class SpotRepository {
  SpotRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<List<TouristSpot>> getSpots() =>
      _readList(AssetPaths.spotsJson, TouristSpot.fromJson);

  Future<List<Tour>> getTours() =>
      _readList(AssetPaths.toursJson, Tour.fromJson);

  Future<List<T>> _readList<T>(
    String path,
    T Function(Map<String, dynamic> json) fromJson,
  ) async {
    // Not cached, so Retry really reads the file again after a failure.
    final source = await _bundle.loadString(path, cache: false);
    final items = jsonDecode(source) as List<dynamic>;
    return items.cast<Map<String, dynamic>>().map(fromJson).toList();
  }
}
