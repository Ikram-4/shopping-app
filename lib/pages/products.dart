import 'package:flutter/material.dart';
import 'package:learn_pr/consts.dart';
import 'package:learn_pr/pages/cart.dart';
import 'package:learn_pr/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class Products extends StatelessWidget {
  Products({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // Navigate to cart page
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Cart()),
              );
            },
          ),
        ],
      ),
      body: Consumer<CartProvider>(
        builder: (context, cartProvider, child) {
          return Center(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                Product product = products[index];
                return ListTile(
                  leading:
                      Container(width: 50, height: 50, color: product.color),
                  title: Text(product.name),
                  trailing: Checkbox(
                    value: cartProvider.items.contains(product),
                    onChanged: (value) {
                      if (value == true) {
                        cartProvider.add(product);
                      } else {
                        cartProvider.remove(product);
                      }
                    },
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
