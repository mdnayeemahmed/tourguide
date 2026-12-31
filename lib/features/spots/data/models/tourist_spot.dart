import 'package:flutter/foundation.dart';

import 'thing_to_visit.dart';

@immutable
class TouristSpot {
  const TouristSpot({
    required this.id,
    required this.name,
    required this.area,
    required this.description,
    required this.images,
    this.aliases = const [],
    this.thingsToVisit = const [],
    this.bestTime,
    this.howToGo,
    this.entryFee,
    this.latitude,
    this.longitude,
    this.isFamous = false,
    this.isFeatured = false,
  });

  /// Throws a [FormatException] when a required field is missing or empty, so
  /// a mistake in the data file is reported instead of showing a broken card.
  factory TouristSpot.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final area = json['area'];
    final description = json['description'];
    final images = _stringList(json['images']);

    if (id is! String ||
        name is! String ||
        area is! String ||
        description is! String ||
        images.isEmpty) {
      throw FormatException('Spot is missing a required field', json);
    }

    return TouristSpot(
      id: id,
      name: name,
      area: area,
      description: description,
      images: images,
      aliases: _stringList(json['aliases']),
      thingsToVisit: List.unmodifiable(
        (json['thingsToVisit'] as List<dynamic>? ?? const [])
            .cast<Map<String, dynamic>>()
            .map(ThingToVisit.fromJson),
      ),
      bestTime: _optionalText(json['bestTime']),
      howToGo: _optionalText(json['howToGo']),
      entryFee: _optionalText(json['entryFee']),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      isFamous: json['isFamous'] as bool? ?? false,
      isFeatured: json['isFeatured'] as bool? ?? false,
    );
  }

  final String id;
  final String name;
  final String area;

  /// Other spellings of the name or area, used only by search.
  final List<String> aliases;
  final String description;

  /// Asset paths. Never empty; the first one is the cover.
  final List<String> images;
  final List<ThingToVisit> thingsToVisit;
  final String? bestTime;
  final String? howToGo;
  final String? entryFee;
  final double? latitude;
  final double? longitude;
  final bool isFamous;
  final bool isFeatured;

  String get coverImage => images.first;

  bool get hasLocation => latitude != null && longitude != null;

  static List<String> _stringList(Object? value) =>
      List.unmodifiable((value as List<dynamic>? ?? const []).cast<String>());

  /// Treats blank text like a missing value so the screen can hide it.
  static String? _optionalText(Object? value) {
    final text = (value as String?)?.trim();
    return text == null || text.isEmpty ? null : text;
  }
}
