import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_safari/data/destinations.dart';
import 'package:flutter_safari/main.dart';
import 'package:flutter_safari/models/destination.dart';
import 'package:flutter_safari/services/favorites_controller.dart';

Future<void> pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  group('Destination model', () {
    test('matches name, country and highlights case-insensitively', () {
      final Destination kyoto =
          destinations.firstWhere((Destination d) => d.name == 'Kyoto');
      expect(kyoto.matches('kyo'), isTrue);
      expect(kyoto.matches('JAPAN'), isTrue);
      expect(kyoto.matches('fushimi'), isTrue);
      expect(kyoto.matches('  '), isTrue);
      expect(kyoto.matches('peru'), isFalse);
    });

    test('hero tags are unique', () {
      final Set<String> tags =
          destinations.map((Destination d) => d.heroTag).toSet();
      expect(tags.length, destinations.length);
    });
  });

  group('FavoritesController', () {
    test('toggle adds, removes and persists', () async {
      final FavoritesController c = FavoritesController();
      await c.toggle('Kyoto');
      expect(c.isFavorite('Kyoto'), isTrue);
      expect(c.count, 1);

      final FavoritesController reloaded = FavoritesController();
      await reloaded.load();
      expect(reloaded.isFavorite('Kyoto'), isTrue);

      await c.toggle('Kyoto');
      expect(c.count, 0);
    });
  });

  group('HomeScreen', () {
    testWidgets('shows destinations and zero favorites', (tester) async {
      await pumpApp(tester);
      expect(find.text('Travel'), findsOneWidget);
      expect(find.text('Kyoto'), findsOneWidget);
      expect(find.text('Favorites: 0'), findsOneWidget);
    });

    testWidgets('toggling a favorite updates the counter', (tester) async {
      await pumpApp(tester);
      await tester.tap(find.byIcon(Icons.favorite_border).first);
      await tester.pumpAndSettle();
      expect(find.text('Favorites: 1'), findsOneWidget);
      expect(find.byIcon(Icons.favorite), findsOneWidget);

      await tester.tap(find.byIcon(Icons.favorite));
      await tester.pumpAndSettle();
      expect(find.text('Favorites: 0'), findsOneWidget);
    });

    testWidgets('loads saved favorites', (tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        FavoritesController.storageKey: <String>['Kyoto', 'Lisbon'],
      });
      await pumpApp(tester);
      expect(find.text('Favorites: 2'), findsOneWidget);
    });

    testWidgets('search filters the list and shows empty state',
        (tester) async {
      await pumpApp(tester);
      await tester.enterText(find.byType(TextField), 'portugal');
      await tester.pumpAndSettle();
      expect(find.text('Lisbon'), findsOneWidget);
      expect(find.text('Kyoto'), findsNothing);

      await tester.enterText(find.byType(TextField), 'zzzz');
      await tester.pumpAndSettle();
      expect(find.text('No destinations found'), findsOneWidget);
    });

    testWidgets('category chip filters the list', (tester) async {
      await pumpApp(tester);
      await tester.tap(find.widgetWithText(ChoiceChip, 'Beach'));
      await tester.pumpAndSettle();
      expect(find.text('Phuket'), findsOneWidget);
      expect(find.text('Kyoto'), findsNothing);

      await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
      await tester.pumpAndSettle();
      expect(find.text('Kyoto'), findsOneWidget);
    });

    testWidgets('sort menu reorders the list', (tester) async {
      await pumpApp(tester);
      // Default order is A-Z, so Cape Town comes before Kyoto.
      expect(tester.getTopLeft(find.text('Cape Town')).dy,
          lessThan(tester.getTopLeft(find.text('Kyoto')).dy));

      await tester.tap(find.byIcon(Icons.sort));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Name Z-A'));
      await tester.pumpAndSettle();
      // Z-A: Reykjavik is first, so Kyoto (if built) is below Reykjavik.
      expect(tester.getTopLeft(find.text('Reykjavik')).dy,
          lessThan(tester.getTopLeft(find.text('Kyoto')).dy));
    });

    testWidgets('favorites only filter', (tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        FavoritesController.storageKey: <String>['Lisbon'],
      });
      await pumpApp(tester);
      await tester.tap(find.widgetWithText(FilterChip, 'Favorites only'));
      await tester.pumpAndSettle();
      expect(find.text('Lisbon'), findsOneWidget);
      expect(find.text('Kyoto'), findsNothing);
    });
  });

  group('DetailScreen', () {
    testWidgets('opens on tap, shows details and favorite toggle works',
        (tester) async {
      await pumpApp(tester);
      await tester.tap(find.text('Kyoto'));
      await tester.pumpAndSettle();

      expect(find.text('Japan'), findsOneWidget);
      expect(find.text('Highlights'), findsOneWidget);
      expect(find.text('Fushimi Inari'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.favorite_border));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.favorite), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Favorites: 1'), findsOneWidget);
    });
  });
}
