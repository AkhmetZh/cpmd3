import 'package:flutter/material.dart';
import '../data/food_data.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favs = foods.where((f) => f.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favs.isEmpty
          ? const Center(child: Text('No favorites'))
          : ListView(
              children: favs.map((f) => ListTile(title: Text(f.name))).toList(),
            ),
    );
  }
}