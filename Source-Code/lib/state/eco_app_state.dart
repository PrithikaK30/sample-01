import 'package:material_ui/material_ui.dart';

import '../data/eco_sample_data.dart';
import '../models/eco_badge.dart';
import '../models/eco_challenge.dart';
import '../models/kid_profile.dart';

class EcoAppState extends ChangeNotifier {
  EcoAppState()
      : _challenges = List<EcoChallenge>.from(EcoSampleData.initialChallenges),
        _profile = const KidProfile(
          name: 'Eco Explorer',
          avatarEmoji: '🌱',
          points: 0,
          streakDays: 1,
          completedChallengeIds: <String>{},
        );

  final List<EcoChallenge> _challenges;
  KidProfile _profile;
  ChallengeCategory? _selectedCategory;

  List<EcoChallenge> get challenges => List.unmodifiable(_challenges);

  List<EcoChallenge> get filteredChallenges {
    if (_selectedCategory == null) {
      return challenges;
    }
    return _challenges
        .where((challenge) => challenge.category == _selectedCategory)
        .toList(growable: false);
  }

  KidProfile get profile => _profile;
  ChallengeCategory? get selectedCategory => _selectedCategory;

  List<EcoBadge> get unlockedBadges => EcoSampleData.badges
      .where((badge) => badge.isUnlocked(_profile.points))
      .toList(growable: false);

  List<EcoBadge> get allBadges => EcoSampleData.badges;

  int get completedCount => _profile.completedChallengeIds.length;

  void selectCategory(ChallengeCategory? category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleChallengeCompletion(String challengeId) {
    final index = _challenges.indexWhere((item) => item.id == challengeId);
    if (index == -1) return;

    final current = _challenges[index];
    final nextCompleted = !current.isCompleted;
    _challenges[index] = current.copyWith(isCompleted: nextCompleted);

    final updatedIds = Set<String>.from(_profile.completedChallengeIds);
    var updatedPoints = _profile.points;

    if (nextCompleted) {
      updatedIds.add(challengeId);
      updatedPoints += current.points;
    } else {
      updatedIds.remove(challengeId);
      updatedPoints = (updatedPoints - current.points).clamp(0, 100000);
    }

    _profile = _profile.copyWith(
      points: updatedPoints,
      completedChallengeIds: updatedIds,
    );
    notifyListeners();
  }
}
