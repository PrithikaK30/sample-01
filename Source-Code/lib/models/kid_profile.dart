class KidProfile {
  const KidProfile({
    required this.name,
    required this.avatarEmoji,
    required this.points,
    required this.streakDays,
    required this.completedChallengeIds,
  });

  final String name;
  final String avatarEmoji;
  final int points;
  final int streakDays;
  final Set<String> completedChallengeIds;

  int get level => (points ~/ 100) + 1;

  KidProfile copyWith({
    String? name,
    String? avatarEmoji,
    int? points,
    int? streakDays,
    Set<String>? completedChallengeIds,
  }) {
    return KidProfile(
      name: name ?? this.name,
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
      points: points ?? this.points,
      streakDays: streakDays ?? this.streakDays,
      completedChallengeIds:
          completedChallengeIds ?? this.completedChallengeIds,
    );
  }
}
