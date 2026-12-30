import 'package:material_ui/material_ui.dart';

import '../models/eco_badge.dart';
import '../models/eco_challenge.dart';

class EcoSampleData {
  static const List<EcoChallenge> initialChallenges = [
    EcoChallenge(
      id: 'sort-recycling',
      title: 'Sort the Recycling Bin',
      description:
          'Separate paper, plastic, and cans into the right recycling bins at home.',
      category: ChallengeCategory.recycling,
      points: 30,
      durationMinutes: 10,
    ),
    EcoChallenge(
      id: 'turn-off-tap',
      title: 'Brush Without Running Water',
      description:
          'Turn off the tap while brushing your teeth morning and night.',
      category: ChallengeCategory.water,
      points: 25,
      durationMinutes: 5,
    ),
    EcoChallenge(
      id: 'lights-out',
      title: 'Lights-Out Patrol',
      description:
          'Check every room and switch off lights and fans nobody is using.',
      category: ChallengeCategory.energy,
      points: 20,
      durationMinutes: 5,
    ),
    EcoChallenge(
      id: 'plant-care',
      title: 'Water a Plant or Tree',
      description:
          'Give a house plant or neighborhood tree some water and check its leaves.',
      category: ChallengeCategory.nature,
      points: 35,
      durationMinutes: 10,
    ),
    EcoChallenge(
      id: 'reusable-bottle',
      title: 'Reusable Bottle Day',
      description:
          'Use a reusable water bottle all day instead of single-use plastic.',
      category: ChallengeCategory.recycling,
      points: 40,
      durationMinutes: 15,
    ),
    EcoChallenge(
      id: 'nature-walk',
      title: 'Mini Litter Pick-Up',
      description:
          'With an adult, pick up 5 pieces of litter on a walk and recycle what you can.',
      category: ChallengeCategory.nature,
      points: 50,
      durationMinutes: 20,
    ),
  ];

  static const List<EcoBadge> badges = [
    EcoBadge(
      id: 'seedling',
      title: 'Green Seedling',
      description: 'Earn your first 25 Eco Points.',
      requiredPoints: 25,
      icon: Icons.eco,
    ),
    EcoBadge(
      id: 'water-guardian',
      title: 'Water Guardian',
      description: 'Reach 75 Eco Points by helping the planet.',
      requiredPoints: 75,
      icon: Icons.water_drop,
    ),
    EcoBadge(
      id: 'earth-champion',
      title: 'Earth Champion',
      description: 'Reach 150 Eco Points across challenges.',
      requiredPoints: 150,
      icon: Icons.public,
    ),
  ];
}
