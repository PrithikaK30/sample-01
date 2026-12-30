import 'package:flutter/material.dart';

import '../screens/badges_screen.dart';
import '../screens/challenges_screen.dart';
import '../screens/home_screen.dart';
import '../screens/learn_screen.dart';
import '../state/eco_progress_controller.dart';
import 'theme.dart';

class EcoKidsApp extends StatefulWidget {
  const EcoKidsApp({super.key});

  @override
  State<EcoKidsApp> createState() => _EcoKidsAppState();
}

class _EcoKidsAppState extends State<EcoKidsApp> {
  int _selectedIndex = 0;
  final EcoProgressController _controller = EcoProgressController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(controller: _controller),
      ChallengesScreen(controller: _controller),
      BadgesScreen(controller: _controller),
      const LearnScreen(),
    ];

    return MaterialApp(
      title: 'EcoKids Challenge',
      theme: EcoTheme.light,
      darkTheme: EcoTheme.dark,
      home: Scaffold(
        appBar: AppBar(title: const Text('EcoKids Challenge')),
        body: screens[_selectedIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.flag_outlined), label: 'Challenges'),
            NavigationDestination(icon: Icon(Icons.emoji_events_outlined), label: 'Badges'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Learn'),
          ],
        ),
      ),
    );
  }
}
