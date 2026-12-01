# tito_travel

Flutter 101 project - User Interface.

A small travel-inspiration app: browse destinations, search and filter them,
open a detail page and keep a list of favorites that survives app restarts.

## Features

- Destination list with cards, category icons and colors
- Live search by name, country or highlight
- Category filter chips (City, Nature, Culture, Beach) and a "Favorites only" chip
- Detail screen with description, best season, budget and highlights
- Hero transition of the destination avatar between list and detail
- Favorites persisted with `shared_preferences`, with a live counter in the app bar
- Empty state when no destination matches

## Project structure

```
lib/
  main.dart                          App entry point and theme
  models/destination.dart            Destination model and Category enum
  data/destinations.dart             Static destination data
  services/favorites_controller.dart ChangeNotifier that persists favorites
  screens/home_screen.dart           List, search and filters
  screens/detail_screen.dart         Destination detail page
test/widget_test.dart                Model, controller and widget tests
```

## Getting started

Requires the Flutter SDK (Dart >=2.18.1 <3.0.0).

```
flutter pub get
flutter run
flutter test
```

## Adding a destination

Append a `Destination` to the list in `lib/data/destinations.dart`. Names must
be unique because they are used as the favorite key and Hero tag.

## Resources

- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter documentation](https://docs.flutter.dev/)
