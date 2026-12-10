import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Item {
  final String title;
  final String subtitle;
  bool isFavorite;

  Item({
    required this.title,
    required this.subtitle,
    this.isFavorite = false,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const ItemListScreen(),
    );
  }
}

class ItemListScreen extends StatefulWidget {
  const ItemListScreen({super.key});

  @override
  State<ItemListScreen> createState() => _ItemListScreenState();
}

class _ItemListScreenState extends State<ItemListScreen> {
  final List<Item> items = [
    Item(
      title: 'Ultra-Wide Workstation Laptop',
      subtitle: 'Dell XPS 15 - 16GB RAM',
    ),
    Item(
      title: 'Headphones',
      subtitle: 'Noise Cancelling Wireless',
    ),
    Item(
      title: 'Backpack',
      subtitle: 'Waterproof 15-inch Laptop Bag',
    ),
  ];

  void _toggleFavorite(int index) {
    setState(() {
      items[index].isFavorite = !items[index].isFavorite;
    });
  }

  void _addItem() {
    setState(() {
      items.add(
        Item(
          title: 'USB-C Hub #${items.length + 1}',
          subtitle: '7-in-1 Multiport Adapter',
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Interactive Items')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: Text(
                item.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item.subtitle),
              trailing: IconButton(
                icon: Icon(
                  item.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: item.isFavorite ? Colors.red : null,
                ),
                onPressed: () => _toggleFavorite(index),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}