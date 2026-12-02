import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/favorites_controller.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({
    super.key,
    required this.destination,
    required this.favorites,
  });

  final Destination destination;
  final FavoritesController favorites;

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 20, color: Colors.grey.shade600),
          const SizedBox(width: 12),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Destination d = destination;
    return AnimatedBuilder(
      animation: favorites,
      builder: (BuildContext context, Widget? child) {
        final bool isFavorite = favorites.isFavorite(d.name);
        return Scaffold(
          appBar: AppBar(
            title: Text(d.name),
            backgroundColor: d.color,
            actions: <Widget>[
              IconButton(
                tooltip: isFavorite ? 'Remove favorite' : 'Add favorite',
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                onPressed: () => favorites.toggle(d.name),
              ),
            ],
          ),
          body: ListView(
            children: <Widget>[
              Container(
                height: 200,
                color: d.color.withOpacity(0.15),
                alignment: Alignment.center,
                child: Hero(
                  tag: d.heroTag,
                  child: CircleAvatar(
                    radius: 64,
                    backgroundColor: d.color,
                    child: Icon(d.icon, size: 64, color: Colors.white),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      d.country,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Chip(label: Text(d.category.label)),
                    const SizedBox(height: 12),
                    Text(d.description, style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 16),
                    _infoRow(Icons.wb_sunny, 'Best season', d.bestSeason),
                    _infoRow(Icons.attach_money, 'Budget', d.budget),
                    const SizedBox(height: 16),
                    const Text(
                      'Highlights',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: <Widget>[
                        for (final String h in d.highlights)
                          Chip(label: Text(h)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
