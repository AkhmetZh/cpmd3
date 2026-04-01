import 'package:flutter/material.dart';
import '../data/food_data.dart';

class DetailsScreen extends StatelessWidget {
  final String id;

  const DetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final food = foods.firstWhere((f) => f.id == id);

    return Scaffold(
      appBar: AppBar(title: Text(food.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, 
          children: [
            Image.network(food.image, height: 200, fit: BoxFit.cover),

            const SizedBox(height: 20),

            Text(food.name,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Text(food.description),

            const SizedBox(height: 10),

            Text('⭐ Rating: ${food.rating}'),

            const SizedBox(height: 10),

            Text('🔥 Calories: ${food.calories} kcal'),

            const SizedBox(height: 20),

            const Text('Ingredients:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            Column(
              children: food.ingredients
                  .map((ing) => Text('• $ing'))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}