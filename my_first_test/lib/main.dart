import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const ItemListScreen(),
    );
  }
}

class ItemListScreen extends StatelessWidget {
  const ItemListScreen({super.key});

  final List> items = const [
    {'title': 'Laptop', 'subtitle': 'Dell XPS 15 - 16GB RAM'},
    {'title': 'Headphones', 'subtitle': 'Noise Cancelling Wireless'},
    {'title': 'Backpack', 'subtitle': 'Waterproof 15-inch Laptop Bag'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Items')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: Text(items[index]['title']!),
              subtitle: Text(items[index]['subtitle']!),
            ),
          );
        },
      ),
    );
  }
}