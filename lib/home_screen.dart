import 'package:flutter/material.dart';
import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> recipes = const [
    {
      'name': 'Spaghetti Bolognese',
      'ingredients': ['Spaghetti', 'Ground beef', 'Tomato sauce', 'Garlic'],
      'instructions':
          '1. Boil spaghetti.\n2. Cook beef.\n3. Mix with sauce and garlic.\n4. Serve hot.'
    },
    {
      'name': 'Chicken Tacos',
      'ingredients': ['Tortillas', 'Chicken', 'Lettuce', 'Cheese', 'Salsa'],
      'instructions':
          '1. Cook chicken.\n2. Warm tortillas.\n3. Add toppings.\n4. Enjoy!'
    },
    {
      'name': 'Fried Rice',
      'ingredients': ['Rice', 'Eggs', 'Soy sauce', 'Vegetables'],
      'instructions':
          '1. Cook rice.\n2. Fry vegetables and eggs.\n3. Add rice and soy sauce.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorite Recipes')),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return ListTile(
            title: Text(recipe['name']),
            trailing: const Icon(Icons.arrow_forward_ios_rounded),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsScreen(recipe: recipe),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
