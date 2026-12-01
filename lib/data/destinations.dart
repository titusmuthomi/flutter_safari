import 'package:flutter/material.dart';

import '../models/destination.dart';

const List<Destination> destinations = <Destination>[
  Destination(
    name: 'Kyoto',
    country: 'Japan',
    category: Category.culture,
    icon: Icons.account_balance,
    color: Color(0xFFC2185B),
    description:
        'Japan\'s former imperial capital is home to thousands of temples, '
        'shrines, tea houses and traditional wooden machiya streets.',
    bestSeason: 'Spring and autumn',
    budget: '\$\$\$',
    highlights: <String>['Fushimi Inari', 'Gion district', 'Arashiyama'],
  ),
  Destination(
    name: 'Cape Town',
    country: 'South Africa',
    category: Category.nature,
    icon: Icons.terrain,
    color: Color(0xFF00796B),
    description:
        'A coastal city beneath Table Mountain, with vineyards, penguins '
        'and dramatic ocean drives nearby.',
    bestSeason: 'November to March',
    budget: '\$\$',
    highlights: <String>['Table Mountain', 'Cape Point', 'Winelands'],
  ),
  Destination(
    name: 'Lisbon',
    country: 'Portugal',
    category: Category.city,
    icon: Icons.location_city,
    color: Color(0xFFF57C00),
    description:
        'Hilly, sunny and walkable, Lisbon mixes historic trams, tiled '
        'facades, fado music and a lively food scene.',
    bestSeason: 'April to October',
    budget: '\$\$',
    highlights: <String>['Alfama', 'Belem Tower', 'Tram 28'],
  ),
  Destination(
    name: 'Reykjavik',
    country: 'Iceland',
    category: Category.nature,
    icon: Icons.ac_unit,
    color: Color(0xFF0288D1),
    description:
        'The gateway to glaciers, geysers, waterfalls and the northern '
        'lights, with geothermal pools in town.',
    bestSeason: 'June to August, or winter for auroras',
    budget: '\$\$\$\$',
    highlights: <String>['Golden Circle', 'Blue Lagoon', 'Northern lights'],
  ),
  Destination(
    name: 'Cusco',
    country: 'Peru',
    category: Category.culture,
    icon: Icons.landscape,
    color: Color(0xFF6D4C41),
    description:
        'The old Inca capital high in the Andes and the starting point '
        'for treks to Machu Picchu.',
    bestSeason: 'May to September',
    budget: '\$',
    highlights: <String>['Machu Picchu', 'Sacred Valley', 'Plaza de Armas'],
  ),
  Destination(
    name: 'Phuket',
    country: 'Thailand',
    category: Category.beach,
    icon: Icons.beach_access,
    color: Color(0xFF00ACC1),
    description:
        'Thailand\'s largest island offers white beaches, island-hopping '
        'boat trips and a busy night market scene.',
    bestSeason: 'November to April',
    budget: '\$',
    highlights: <String>['Phi Phi Islands', 'Patong', 'Old Town'],
  ),
  Destination(
    name: 'New York',
    country: 'USA',
    category: Category.city,
    icon: Icons.apartment,
    color: Color(0xFF5E35B1),
    description:
        'The city that never sleeps: world-class museums, Broadway, '
        'parks and food from every corner of the globe.',
    bestSeason: 'September to November',
    budget: '\$\$\$\$',
    highlights: <String>['Central Park', 'Broadway', 'The Met'],
  ),
  Destination(
    name: 'Maldives',
    country: 'Maldives',
    category: Category.beach,
    icon: Icons.pool,
    color: Color(0xFF26A69A),
    description:
        'Over a thousand coral islands with turquoise lagoons, overwater '
        'villas and some of the best snorkelling on Earth.',
    bestSeason: 'December to April',
    budget: '\$\$\$\$',
    highlights: <String>['Snorkelling', 'Overwater villas', 'Sandbanks'],
  ),
];
