# flutter_safari

Flutter 101 project - User Interface.

A small travel-inspiration app: browse destinations, search and filter them,
open a detail page and keep a list of favorites that survives app restarts.

## Features

- Destination list with cards, category icons and colors
- Sort menu (name A-Z, Z-A, budget)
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

## Tests

`flutter test` runs `test/widget_test.dart`:

- Destination model: search matching and unique Hero tags
- FavoritesController: toggling and persistence (mocked `shared_preferences`)
- HomeScreen: initial list, sorting, favorite counter, loading saved favorites, search,
  empty state, category chips and the favorites-only filter
- DetailScreen: navigation, details, favorite toggle and counter on return

## Known limitations

- Destinations are a static in-code list; there is no network or database.
- Destinations use icons and colors instead of photos.
- Platform folders (Android, iOS, macOS, Linux, Windows, web) use the name
  `flutter_safari` / "Flutter Safari" and the ID above.
- Favorites are keyed by destination name, so names must stay unique.
- Release builds are signed with the debug keys (`android/app/build.gradle`).
  Publishing needs a keystore owned by the publisher, which cannot be created
  here. The application ID `io.github.titusmuthomi.fluttersafari` is used for
  Android, iOS and macOS; change it if you publish under another identity.
- The `TODO` notes in `linux/flutter/CMakeLists.txt` and
  `windows/flutter/CMakeLists.txt` come from the Flutter tool template and
  are left untouched.
- The code has been checked by reading only; run `flutter pub get` (which
  updates `pubspec.lock` for `shared_preferences`) and `flutter test` first.

## Adding a destination

Append a `Destination` to the list in `lib/data/destinations.dart`. Names must
be unique because they are used as the favorite key and Hero tag.

## Resources

- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter documentation](https://docs.flutter.dev/)
