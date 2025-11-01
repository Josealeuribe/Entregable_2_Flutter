import 'package:flutter/material.dart';
import '../widgets/recipe_card.dart';

class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Menú Postres',
          style: TextStyle(
            fontSize: 20,
            color: Color.fromARGB(214, 255, 255, 255),
            fontFamily: 'Georgia',
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 52, 111, 108),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          RecipeCard(
            title: 'Tembleque',
            description:
                'Postre tradicional puertorriqueño, conocido por ser un pudín espeso y suave, hecho a base de leche de coco.',
            imagePath: 'assets/images/image1.jpg',
            rating: 4.5,
            reviews: 170,
            prep: '25 min',
            cook: '1 hr',
            feeds: '4-6',
          ),
          RecipeCard(
            title: 'Flan de Queso',
            description:
                'Un postre cremoso y dulce hecho con queso crema, huevos y leche condensada, con caramelo en la parte superior.',
            imagePath: 'assets/images/image2.webp',
            rating: 5.0,
            reviews: 240,
            prep: '20 min',
            cook: '45 min',
            feeds: '6-8',
          ),
          RecipeCard(
            title: 'Bizcocho de Vainilla',
            description:
                'Clásico pastel de vainilla, esponjoso y aromático, ideal para cualquier ocasión.',
            imagePath: 'assets/images/image3.jpg',
            rating: 4.0,
            reviews: 120,
            prep: '30 min',
            cook: '1 hr',
            feeds: '8-10',
          ),
        ],
      ),
    );
  }
}
