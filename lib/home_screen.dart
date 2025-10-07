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
    {
      'name': 'Alfredo Pasta',
      'ingredients': ['Fettuccine Noodles', 'Butter', 'Heavy cream', 'Parmesan cheese (real parm not that powdered stuff)'],
      'instructions':
          '1. Cook fettuccine.\n2. Melt butter and add cream.\n3. Stir in cheese until melted in pan.\n4. Combine with pasta.'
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
