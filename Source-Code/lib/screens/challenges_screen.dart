import 'package:flutter/material.dart';

import '../state/eco_progress_controller.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key, required this.controller});

  final EcoProgressController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.challenges.length,
          itemBuilder: (context, index) {
            final challenge = controller.challenges[index];
            final done = controller.isCompleted(challenge.id);
            return Card(
              child: CheckboxListTile(
                value: done,
                onChanged: (_) => controller.toggleChallenge(challenge.id),
                title: Text(challenge.title),
                subtitle: Text('${challenge.category.label} • +${challenge.points} pts\n${challenge.description}'),
                isThreeLine: true,
              ),
            );
          },
        );
      },
    );
  }
}
