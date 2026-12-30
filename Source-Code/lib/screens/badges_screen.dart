import 'package:material_ui/material_ui.dart';

import '../state/eco_app_state.dart';

class BadgesScreen extends StatelessWidget {
  const BadgesScreen({super.key, required this.state});

  final EcoAppState state;

  @override
  Widget build(BuildContext context) {
    final points = state.profile.points;
    final badges = state.allBadges;

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: badges.length,
      itemBuilder: (context, index) {
        final badge = badges[index];
        final unlocked = badge.isUnlocked(points);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: unlocked
                  ? Colors.green.withValues(alpha: 0.18)
                  : Colors.grey.withValues(alpha: 0.18),
              child: Icon(
                badge.icon,
                color: unlocked ? Colors.green : Colors.grey,
              ),
            ),
            title: Text(badge.title),
            subtitle: Text(
              '${badge.description} (${badge.requiredPoints} pts)',
            ),
            trailing: Icon(
              unlocked ? Icons.verified : Icons.lock_outline,
              color: unlocked ? Colors.green : Colors.grey,
            ),
          ),
        );
      },
    );
  }
}
