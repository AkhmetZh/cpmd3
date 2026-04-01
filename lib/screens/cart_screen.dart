import 'package:flutter/material.dart';
import '../data/food_data.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = foods.where((f) => f.quantity > 0).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: cart.isEmpty
          ? const Center(child: Text('Cart is empty'))
          : ListView(
              children: cart.map((f) {
                return ListTile(
                  title: Text(f.name),
                  subtitle: Text('Qty: ${f.quantity}'),
                );
              }).toList(),
            ),
    );
  }
}