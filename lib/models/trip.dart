import 'place.dart';

// Modèle représentant un voyage planifié par l'utilisateur
class Trip {
  final String id;
  final String name;
  final Place destination; // On réutilise le modèle Place existant
  final DateTime date;
  final String description; // Facultative (chaîne vide si non saisie)

  Trip({
    required this.id,
    required this.name,
    required this.destination,
    required this.date,
    this.description = '',
  });

  // Date au format jj/mm/aaaa
  String get formattedDate {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }
}