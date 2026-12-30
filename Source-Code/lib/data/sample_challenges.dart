import '../models/challenge.dart';

const List<EcoChallenge> sampleChallenges = [
  EcoChallenge(
    id: 'water-1',
    title: 'Turn Off the Tap',
    description: 'Turn off the water while brushing your teeth.',
    category: ChallengeCategory.water,
    points: 10,
  ),
  EcoChallenge(
    id: 'energy-1',
    title: 'Lights Out Hero',
    description: 'Switch off lights when leaving a room.',
    category: ChallengeCategory.energy,
    points: 15,
  ),
  EcoChallenge(
    id: 'recycling-1',
    title: 'Sort the Bin',
    description: 'Separate paper, plastic, and cans into recycling.',
    category: ChallengeCategory.recycling,
    points: 20,
  ),
  EcoChallenge(
    id: 'nature-1',
    title: 'Plant Buddy',
    description: 'Water a plant or help care for a garden.',
    category: ChallengeCategory.nature,
    points: 25,
  ),
];

const List<EcoBadge> sampleBadges = [
  EcoBadge(
    id: 'sprout',
    name: 'Eco Sprout',
    description: 'Earn 10 eco points to start your journey.',
    requiredPoints: 10,
  ),
  EcoBadge(
    id: 'guardian',
    name: 'Planet Guardian',
    description: 'Earn 30 eco points by completing challenges.',
    requiredPoints: 30,
  ),
  EcoBadge(
    id: 'champion',
    name: 'Earth Champion',
    description: 'Earn 60 eco points to become an Earth Champion!',
    requiredPoints: 60,
  ),
];
