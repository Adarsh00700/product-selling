import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Define a list of product objects
    final List<Map<String, dynamic>> products = [
      {'name': 'Laptop', 'price': '\$999', 'icon': Icons.laptop},
      {'name': 'Smartphone', 'price': '\$699', 'icon': Icons.phone_android},
      {'name': 'Headphones', 'price': '\$199', 'icon': Icons.headphones},
      {'name': 'Smartwatch', 'price': '\$299', 'icon': Icons.watch},
      {'name': 'Camera', 'price': '\$549', 'icon': Icons.camera_alt},
      {'name': 'EarBuds', 'price': '\$200', 'icon': Icons.earbuds},
      {'name': 'Laptop', 'price': '\$999', 'icon': Icons.laptop},
      {'name': 'Smartphone', 'price': '\$699', 'icon': Icons.phone_android},
      {'name': 'Headphones', 'price': '\$199', 'icon': Icons.headphones},
      {'name': 'Smartwatch', 'price': '\$299', 'icon': Icons.watch},
      {'name': 'Camera', 'price': '\$549', 'icon': Icons.camera_alt},
      {'name': 'EarBuds', 'price': '\$200', 'icon': Icons.earbuds},
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('USED PRODUCTS FOR SALE')),
        body: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            return Card(
              // Added a Card for a better look
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                // 2. Add the icon to the start
                leading: CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Icon(
                    products[index]['icon'],
                    color: const Color.fromARGB(255, 230, 34, 34),
                  ),
                ),
                title: Text(
                  products[index]['name'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Price: ${products[index]['price']}'),
                // 3. Add a "Buy" button at the end
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  print('Selected: ${products[index]['name']}');
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
