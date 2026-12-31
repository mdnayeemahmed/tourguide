import 'package:flutter/foundation.dart';

/// One thing to see or do at a spot.
@immutable
class ThingToVisit {
  const ThingToVisit({
    required this.name,
    required this.description,
    required this.image,
  });

  factory ThingToVisit.fromJson(Map<String, dynamic> json) => ThingToVisit(
    name: json['name'] as String,
    description: json['description'] as String,
    image: json['image'] as String,
  );

  final String name;
  final String description;

  /// Asset path.
  final String image;
}
