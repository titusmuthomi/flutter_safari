import 'package:flutter/material.dart';

import '../data/destinations.dart';
import '../models/destination.dart';
import '../services/favorites_controller.dart';
import 'detail_screen.dart';

enum SortOrder { nameAsc, nameDesc, budgetLow }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FavoritesController _favorites = FavoritesController();
  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  Category? _category; // null means all categories
  bool _favoritesOnly = false;
  SortOrder _sort = SortOrder.nameAsc;

  @override
  void initState() {
    super.initState();
    _favorites.load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _favorites.dispose();
    super.dispose();
  }

  List<Destination> get _visible {
    return destinations.where((Destination d) {
      if (_category != null && d.category != _category) return false;
      if (_favoritesOnly && !_favorites.isFavorite(d.name)) return false;
      return d.matches(_query);
    }).toList()
      ..sort((Destination a, Destination b) {
        switch (_sort) {
          case SortOrder.nameAsc:
            return a.name.compareTo(b.name);
          case SortOrder.nameDesc:
            return b.name.compareTo(a.name);
          case SortOrder.budgetLow:
            final int c = a.budget.length.compareTo(b.budget.length);
            return c != 0 ? c : a.name.compareTo(b.name);
        }
      });
  }

  void _open(Destination d) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            DetailScreen(destination: d, favorites: _favorites),
      ),
    );
  }

  Widget _filters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            ChoiceChip(
              label: const Text('All'),
              selected: _category == null,
              onSelected: (_) => setState(() => _category = null),
            ),
            for (final Category c in Category.values)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: ChoiceChip(
                  label: Text(c.label),
                  selected: _category == c,
                  onSelected: (bool selected) =>
                      setState(() => _category = selected ? c : null),
                ),
              ),
            const SizedBox(width: 16),
            FilterChip(
              avatar: const Icon(Icons.favorite, size: 16),
              label: const Text('Favorites only'),
              selected: _favoritesOnly,
              onSelected: (bool v) => setState(() => _favoritesOnly = v),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(Destination d) {
    final bool isFavorite = _favorites.isFavorite(d.name);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        onTap: () => _open(d),
        leading: Hero(
          tag: d.heroTag,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: d.color,
            child: Icon(d.icon, color: Colors.white),
          ),
        ),
        title: Text(
          d.name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        subtitle: Text('${d.country}  •  ${d.category.label}'),
        trailing: IconButton(
          tooltip: isFavorite ? 'Remove favorite' : 'Add favorite',
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          color: isFavorite ? Colors.red : null,
          onPressed: () => _favorites.toggle(d.name),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _favorites,
      builder: (BuildContext context, Widget? child) {
        final List<Destination> items = _visible;
        return Scaffold(
          appBar: AppBar(
            title: Text(widget.title),
            actions: <Widget>[
              PopupMenuButton<SortOrder>(
                tooltip: 'Sort',
                icon: const Icon(Icons.sort),
                initialValue: _sort,
                onSelected: (SortOrder v) => setState(() => _sort = v),
                itemBuilder: (BuildContext context) =>
                    const <PopupMenuEntry<SortOrder>>[
                  PopupMenuItem<SortOrder>(
                    value: SortOrder.nameAsc,
                    child: Text('Name A-Z'),
                  ),
                  PopupMenuItem<SortOrder>(
                    value: SortOrder.nameDesc,
                    child: Text('Name Z-A'),
                  ),
                  PopupMenuItem<SortOrder>(
                    value: SortOrder.budgetLow,
                    child: Text('Budget: low first'),
                  ),
                ],
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Text('Favorites: ${_favorites.count}'),
                ),
              ),
            ],
          ),
          body: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search destinations',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(28)),
                    ),
                  ),
                  onChanged: (String v) => setState(() => _query = v),
                ),
              ),
              _filters(),
              const SizedBox(height: 4),
              Expanded(
                child: items.isEmpty
                    ? const Center(child: Text('No destinations found'))
                    : ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (BuildContext context, int index) =>
                            _card(items[index]),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
