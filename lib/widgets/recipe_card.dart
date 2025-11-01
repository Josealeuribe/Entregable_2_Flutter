import 'package:flutter/material.dart';
import 'recipe_info.dart';
import 'recipe_image.dart';

class RecipeCard extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;
  final double rating;
  final int reviews;
  final String prep;
  final String cook;
  final String feeds;

  const RecipeCard({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.rating,
    required this.reviews,
    required this.prep,
    required this.cook,
    required this.feeds,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: RecipeInfo(
                title: title,
                description: description,
                rating: rating,
                reviews: reviews,
                prep: prep,
                cook: cook,
                feeds: feeds,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              flex: 1,
              child: RecipeImage(imagePath: imagePath),
            ),
          ],
        ),
        const SizedBox(height: 25),
        const Divider(
          color: Colors.black26,
          thickness: 1,
          indent: 20,
          endIndent: 20,
        ),
        const SizedBox(height: 25),
      ],
    );
  }
}
