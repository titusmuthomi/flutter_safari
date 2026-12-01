import 'package:flutter/material.dart';

/// Broad kind of trip a destination is best suited for.
enum Category { city, nature, culture, beach }

extension CategoryLabel on Category {
  String get label {
    switch (this) {
      case Category.city:
        return 'City';
      case Category.nature:
        return 'Nature';
      case Category.culture:
        return 'Culture';
      case Category.beach:
        return 'Beach';
    }
  }
}

/// An immutable travel destination.
class Destination {
  const Destination({
    required this.name,
    required this.country,
    required this.category,
    required this.icon,
    required this.color,
    required this.description,
    required this.bestSeason,
    required this.budget,
    required this.highlights,
  });

  final String name;
  final String country;
  final Category category;
  final IconData icon;
  final Color color;
  final String description;
  final String bestSeason;
  final String budget;
  final List<String> highlights;

  /// Unique Hero tag for this destination.
  String get heroTag => 'destination-$name';

  /// True when [query] occurs in the name, country or a highlight.
  bool matches(String query) {
    final String q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return name.toLowerCase().contains(q) ||
        country.toLowerCase().contains(q) ||
        highlights.any((String h) => h.toLowerCase().contains(q));
  }
}
