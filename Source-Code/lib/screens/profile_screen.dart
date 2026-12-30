import 'package:material_ui/material_ui.dart';

import '../state/eco_app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.state});

  final EcoAppState state;

  @override
  Widget build(BuildContext context) {
    final profile = state.profile;
    final unlockedCount = state.unlockedBadges.length;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    profile.avatarEmoji,
                    style: const TextStyle(fontSize: 48),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    profile.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text('Level ${profile.level}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.stars, color: Colors.amber),
              title: const Text('Eco Points'),
              trailing: Text('${profile.points}'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.local_fire_department, color: Colors.orange),
              title: const Text('Daily Streak'),
              trailing: Text('${profile.streakDays} day(s)'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.emoji_events, color: Colors.green),
              title: const Text('Badges Unlocked'),
              trailing: Text('$unlockedCount / ${state.allBadges.length}'),
            ),
          ),
        ],
      ),
    );
  }
}
