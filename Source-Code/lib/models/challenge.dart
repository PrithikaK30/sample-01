enum ChallengeCategory {
  water('Water'),
  energy('Energy'),
  recycling('Recycling'),
  nature('Nature');

  const ChallengeCategory(this.label);
  final String label;
}

class EcoChallenge {
  const EcoChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.points,
  });

  final String id;
  final String title;
  final String description;
  final ChallengeCategory category;
  final int points;
}

class EcoBadge {
  const EcoBadge({
    required this.id,
    required this.name,
    required this.description,
    required this.requiredPoints,
  });

  final String id;
  final String name;
  final String description;
  final int requiredPoints;
}
