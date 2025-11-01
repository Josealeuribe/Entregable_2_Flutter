import 'package:flutter/material.dart';

class RecipeHeader extends StatelessWidget {
  final String title;

  const RecipeHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black45),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: 'Georgia',
          color: Color.fromARGB(169, 90, 148, 103),
        ),
      ),
    );
  }
}
