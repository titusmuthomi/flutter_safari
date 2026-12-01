import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tito Travel',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(title: 'Travel'),
    );
  }
}

class Destination {
  const Destination(this.name, this.country, this.icon);

  final String name;
  final String country;
  final IconData icon;
}

const List<Destination> destinations = <Destination>[
  Destination('Kyoto', 'Japan', Icons.temple_buddhist),
  Destination('Cape Town', 'South Africa', Icons.terrain),
  Destination('Lisbon', 'Portugal', Icons.directions_boat),
  Destination('Reykjavik', 'Iceland', Icons.ac_unit),
  Destination('Cusco', 'Peru', Icons.landscape),
];

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Set<String> _favorites = <String>{};

  void _toggleFavorite(String name) {
    setState(() {
      if (!_favorites.remove(name)) {
        _favorites.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: <Widget>[
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text('Favorites: ${_favorites.length}'),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: destinations.length,
        itemBuilder: (BuildContext context, int index) {
          final Destination d = destinations[index];
          final bool isFavorite = _favorites.contains(d.name);
          return ListTile(
            leading: Icon(d.icon),
            title: Text(d.name),
            subtitle: Text(d.country),
            trailing: IconButton(
              tooltip: isFavorite ? 'Remove favorite' : 'Add favorite',
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
              color: isFavorite ? Colors.red : null,
              onPressed: () => _toggleFavorite(d.name),
            ),
          );
        },
      ),
    );
  }
}
