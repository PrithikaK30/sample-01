import 'package:flutter/foundation.dart';

import '../data/sample_challenges.dart';
import '../models/challenge.dart';

class EcoProgressController extends ChangeNotifier {
  final Set<String> _completedIds = <String>{};

  List<EcoChallenge> get challenges => sampleChallenges;
  List<EcoBadge> get badges => sampleBadges;

  bool isCompleted(String challengeId) => _completedIds.contains(challengeId);

  int get completedCount => _completedIds.length;

  int get totalPoints => challenges
      .where((c) => _completedIds.contains(c.id))
      .fold(0, (sum, c) => sum + c.points);

  void toggleChallenge(String challengeId) {
    if (_completedIds.contains(challengeId)) {
      _completedIds.remove(challengeId);
    } else {
      _completedIds.add(challengeId);
    }
    notifyListeners();
  }
}
