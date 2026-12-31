import 'package:flutter/foundation.dart';

/// A read-only suggested trip that groups several spots.
@immutable
class Tour {
  const Tour({
    required this.id,
    required this.title,
    required this.days,
    required this.coverImage,
    required this.spotIds,
  });

  factory Tour.fromJson(Map<String, dynamic> json) => Tour(
    id: json['id'] as String,
    title: json['title'] as String,
    days: json['days'] as int,
    coverImage: json['coverImage'] as String,
    spotIds: List.unmodifiable(
      (json['spotIds'] as List<dynamic>).cast<String>(),
    ),
  );

  final String id;
  final String title;
  final int days;
  final String coverImage;

  /// Spot ids in visiting order.
  final List<String> spotIds;

  String get durationLabel => days == 1 ? '1 day' : '$days days';
}
