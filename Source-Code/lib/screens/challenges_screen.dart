import 'package:material_ui/material_ui.dart';

import '../models/eco_challenge.dart';
import '../state/eco_app_state.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key, required this.state});

  final EcoAppState state;

  @override
  Widget build(BuildContext context) {
    final challenges = state.filteredChallenges;
    final selected = state.selectedCategory;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Eco Points: ${state.profile.points}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Text(
                'Done: ${state.completedCount}/${state.challenges.length}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: const Text('All'),
                  selected: selected == null,
                  onSelected: (_) => state.selectCategory(null),
                ),
              ),
              for (final category in ChallengeCategory.values)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(category.label),
                    selected: selected == category,
                    onSelected: (_) => state.selectCategory(category),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: challenges.length,
            itemBuilder: (context, index) {
              final challenge = challenges[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: challenge.category.color.withValues(alpha: 0.15),
                    child: Icon(
                      challenge.category.icon,
                      color: challenge.category.color,
                    ),
                  ),
                  title: Text(challenge.title),
                  subtitle: Text(
                    '${challenge.description}\n+${challenge.points} pts • ${challenge.durationMinutes} min',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: Icon(
                      challenge.isCompleted
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: challenge.isCompleted ? Colors.green : null,
                    ),
                    onPressed: () =>
                        state.toggleChallengeCompletion(challenge.id),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
