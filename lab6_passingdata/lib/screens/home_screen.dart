
import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Product> products = const [
    Product(
      id: 'P001',
      title: 'WIRELESS MOUSE',
      description: 'A wireless mouse designed for convenient computer navigation.',
      rating: 4.5,
      price: 500,
    ),
    Product(
      id: 'P002',
      title: 'KEYBOARD',
      description: 'A computer keyboard used for typing and entering commands.',
      rating: 4.7,
      price: 850,
    ),
    Product(
      id: 'P003',
      title: 'HEADPHONES',
      description: 'Headphones designed for listening to music and audio.',
      rating: 4.8,
      price: 1200,
    ),
    Product(
      id: 'P004',
      title: 'SMARTPHONE',
      description: 'A mobile device for communication and entertainment.',
      rating: 4.6,
      price: 8500,
    ),
    Product(
      id: 'P005',
      title: 'LAPTOP',
      description: 'A portable computer suitable for work and studying.',
      rating: 4.9,
      price: 35000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            elevation: 2,
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: const Icon(
                Icons.shopping_bag,
                color: Colors.green,
                size: 35,
              ),
              title: Text(
                product.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Rating: ${product.rating}/5\n₱${product.price.toStringAsFixed(0)}',
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.green,
                size: 18,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(
                      product: product,
                    ),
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
