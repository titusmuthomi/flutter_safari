import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tito_travel/main.dart';

void main() {
  testWidgets('Destination list and favorites', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Travel'), findsOneWidget);
    expect(find.text('Kyoto'), findsOneWidget);
    expect(find.text('Favorites: 0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();

    expect(find.text('Favorites: 1'), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pump();

    expect(find.text('Favorites: 0'), findsOneWidget);
  });
}
