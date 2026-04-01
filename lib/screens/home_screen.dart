import 'package:flutter/material.dart';
import '../data/food_data.dart';
import '../widgets/food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

String selectedCategory = 'All';

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final categories = ['All', 'Fast Food', 'Asian'];

    final filtered = selectedCategory == 'All'
        ? foods
        : foods.where((f) => f.category == selectedCategory).toList();

    return Column(
      children: [
        DropdownButton(
          value: selectedCategory,
          items: categories
              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
              .toList(),
          onChanged: (value) {
            setState(() {
              selectedCategory = value!;
            });
          },
        ),

        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final food = filtered[index];
              return FoodCard(
                food: food,
                onFavorite: () {
                  setState(() => food.isFavorite = !food.isFavorite);
                },
                onAdd: () {
                  setState(() => food.quantity++);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}