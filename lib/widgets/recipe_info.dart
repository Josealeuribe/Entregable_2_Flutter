import 'package:flutter/material.dart';
import 'recipe_header.dart';

class RecipeInfo extends StatelessWidget {
  final String title;
  final String description;
  final double rating;
  final int reviews;
  final String prep;
  final String cook;
  final String feeds;

  const RecipeInfo({
    super.key,
    required this.title,
    required this.description,
    required this.rating,
    required this.reviews,
    required this.prep,
    required this.cook,
    required this.feeds,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RecipeHeader(title: title),
        const SizedBox(height: 10),
        Text(
          description,
          style: const TextStyle(
            fontSize: 12,
            color: Color.fromARGB(222, 0, 0, 0),
            fontFamily: 'Georgia',
          ),
        ),
        const SizedBox(height: 15),

        // ⭐ Estrellas y reseñas
        Row(
          children: [
            ...List.generate(
              rating.floor(),
              (_) => const Icon(Icons.star, color: Color.fromARGB(165, 239, 216, 62), size: 20),
            ),
            if (rating % 1 != 0)
              const Icon(Icons.star_half, color: Color.fromARGB(165, 239, 216, 62), size: 20),
            const SizedBox(width: 8),
            Text(
              '$reviews Reviews',
              style: const TextStyle(
                fontSize: 12,
                color: Color.fromARGB(198, 204, 110, 110),
                fontFamily: 'Georgia',
              ),
            ),
          ],
        ),

        const SizedBox(height: 15),

        // ⏰ Info de preparación
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _InfoItem(icon: Icons.kitchen, label: 'PREP', value: prep),
            ),
            Expanded(
              child: _InfoItem(icon: Icons.timer, label: 'COOK', value: cook),
            ),
            Expanded(
              child: _InfoItem(icon: Icons.restaurant, label: 'FEEDS', value: feeds),
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color.fromARGB(255, 52, 111, 108)),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: 'Georgia',
            color: Colors.black54,
            fontSize: 12,
          ),
        ),
        Text(value),
      ],
    );
  }
}
