import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the set of favorite destination names and persists it on disk.
// Favorites are stored as a sorted string list under [storageKey].
class FavoritesController extends ChangeNotifier {
  static const String storageKey = 'favorites';

  final Set<String> _names = <String>{};

  Set<String> get names => Set<String>.unmodifiable(_names);
  int get count => _names.length;

  bool isFavorite(String name) => _names.contains(name);

  /// Loads previously saved favorites.
  Future<void> load() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      _names
        ..clear()
        ..addAll(prefs.getStringList(storageKey) ?? <String>[]);
      notifyListeners();
    } catch (e) {
      debugPrint('Could not load favorites: $e');
    }
  }

  /// Adds or removes [name] and saves the result.
  Future<void> toggle(String name) async {
    if (!_names.remove(name)) {
      _names.add(name);
    }
    notifyListeners();
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(storageKey, _names.toList()..sort());
    } catch (e) {
      debugPrint('Could not save favorites: $e');
    }
  }
}
