import 'package:material_ui/material_ui.dart';

class EcoBadge {
  const EcoBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.requiredPoints,
    required this.icon,
  });

  final String id;
  final String title;
  final String description;
  final int requiredPoints;
  final IconData icon;

  bool isUnlocked(int totalPoints) => totalPoints >= requiredPoints;
}
