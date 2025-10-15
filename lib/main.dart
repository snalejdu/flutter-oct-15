import 'package:flutter/material.dart';

void main() {
  runApp(TravelApp());
}

class TravelApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Destinations Guide',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TravelListPage(),
    );
  }
}

class TravelListPage extends StatelessWidget {
  final List<Map<String, String>> destinations = [
    {'place': 'Paris', 'country': 'France'},
    {'place': 'Tokyo', 'country': 'Japan'},
    {'place': 'New York', 'country': 'USA'},
    {'place': 'Sydney', 'country': 'Australia'},
    {'place': 'Bohol', 'country': 'Philippines'},
    {'place': 'Tubigon', 'country': 'Bohol'},
    {'place': 'MDC', 'country': 'Tubigon'},

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Destinations Guide'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final destination = destinations[index];
          final place = destination['place']!;
          final country = destination['country']!;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Colors.redAccent),
              title: Text(place,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text(country, style: const TextStyle(fontSize: 15)),
              trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Viewing details for $place, $country.'),
                    ),
                  );
                },
                child: const Text('View Details'),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('You selected $place in $country!'),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
