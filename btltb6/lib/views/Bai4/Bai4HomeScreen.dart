import 'package:btltb6/views/Bai4/Product.dart';
import 'package:btltb6/views/Bai4/detailScreen.dart';
import 'package:flutter/material.dart';

class Bai4HomeScreen extends StatelessWidget {
  final List<Product> products = [
    Product(name: 'iPhone', price: 1000),
    Product(name: 'Samsung', price: 900),
    Product(name: 'Xiaomi', price: 500),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product List')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return Card(
            child: ListTile(
              title: Text(p.name),
              subtitle: Text('\$${p.price}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(product: p),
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
