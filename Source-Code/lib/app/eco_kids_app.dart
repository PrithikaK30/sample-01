import 'package:material_ui/material_ui.dart';

import '../screens/badges_screen.dart';
import '../screens/challenges_screen.dart';
import '../screens/profile_screen.dart';
import '../state/eco_app_state.dart';

class EcoKidsApp extends StatelessWidget {
  const EcoKidsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoKids Challenge',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const EcoKidsShell(),
    );
  }
}

class EcoKidsShell extends StatefulWidget {
  const EcoKidsShell({super.key});

  @override
  State<EcoKidsShell> createState() => _EcoKidsShellState();
}

class _EcoKidsShellState extends State<EcoKidsShell> {
  final EcoAppState _state = EcoAppState();
  int _currentIndex = 0;

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final screens = [
          ChallengesScreen(state: _state),
          BadgesScreen(state: _state),
          ProfileScreen(state: _state),
        ];

        const titles = [
          'EcoKids Challenges',
          'Eco Badges',
          'My Eco Profile',
        ];

        return Scaffold(
          appBar: AppBar(
            title: Text(titles[_currentIndex]),
          ),
          body: screens[_currentIndex],
          bottomNavigationBar: NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.eco_outlined),
                selectedIcon: Icon(Icons.eco),
                label: 'Challenges',
              ),
              NavigationDestination(
                icon: Icon(Icons.emoji_events_outlined),
                selectedIcon: Icon(Icons.emoji_events),
                label: 'Badges',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
