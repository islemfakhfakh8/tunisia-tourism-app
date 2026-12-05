import 'package:flutter/material.dart';

// Affiche une note sur 5 sous forme d'étoiles
class RatingStars extends StatelessWidget {
  final double rating;
  final double size;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 20,
  });

  // Choisit l'icône de l'étoile selon sa position (0 à 4)
  IconData starIcon(int index) {
    if (rating >= index + 0.75) {
      return Icons.star;
    }
    if (rating >= index + 0.25) {
      return Icons.star_half;
    }
    return Icons.star_border;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          starIcon(index),
          color: Colors.orange,
          size: size,
        );
      }),
    );
  }
}
