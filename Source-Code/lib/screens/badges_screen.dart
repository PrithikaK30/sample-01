import 'package:flutter/material.dart';

import '../state/eco_progress_controller.dart';

class BadgesScreen extends StatelessWidget {
  const BadgesScreen({super.key, required this.controller});

  final EcoProgressController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final points = controller.totalPoints;
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.badges.length,
          itemBuilder: (context, index) {
            final badge = controller.badges[index];
            final unlocked = points >= badge.requiredPoints;
            return Card(
              child: ListTile(
                leading: Icon(
                  unlocked ? Icons.emoji_events : Icons.lock_outline,
                  color: unlocked ? Theme.of(context).colorScheme.primary : null,
                ),
                title: Text(badge.name),
                subtitle: Text('${badge.description} (${badge.requiredPoints} pts)'),
                trailing: Text(unlocked ? 'Unlocked' : 'Locked'),
              ),
            );
          },
        );
      },
    );
  }
}
