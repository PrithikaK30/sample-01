import 'package:material_ui/material_ui.dart';

enum ChallengeCategory {
  recycling,
  water,
  energy,
  nature,
}

extension ChallengeCategoryX on ChallengeCategory {
  String get label {
    switch (this) {
      case ChallengeCategory.recycling:
        return 'Recycling';
      case ChallengeCategory.water:
        return 'Water Saver';
      case ChallengeCategory.energy:
        return 'Energy Hero';
      case ChallengeCategory.nature:
        return 'Nature Care';
    }
  }

  IconData get icon {
    switch (this) {
      case ChallengeCategory.recycling:
        return Icons.recycling;
      case ChallengeCategory.water:
        return Icons.water_drop;
      case ChallengeCategory.energy:
        return Icons.bolt;
      case ChallengeCategory.nature:
        return Icons.park;
    }
  }

  Color get color {
    switch (this) {
      case ChallengeCategory.recycling:
        return Colors.green;
      case ChallengeCategory.water:
        return Colors.blue;
      case ChallengeCategory.energy:
        return Colors.amber;
      case ChallengeCategory.nature:
        return Colors.teal;
    }
  }
}

class EcoChallenge {
  const EcoChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.points,
    required this.durationMinutes,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String description;
  final ChallengeCategory category;
  final int points;
  final int durationMinutes;
  final bool isCompleted;

  EcoChallenge copyWith({
    String? id,
    String? title,
    String? description,
    ChallengeCategory? category,
    int? points,
    int? durationMinutes,
    bool? isCompleted,
  }) {
    return EcoChallenge(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      points: points ?? this.points,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
