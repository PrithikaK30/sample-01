import 'package:flutter/material.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  static const List<Map<String, String>> _tips = [
    {
      'title': 'Save Water',
      'body': 'A running tap can waste up to 6 liters of water every minute.',
    },
    {
      'title': 'Save Energy',
      'body': 'Unplugging chargers when not in use helps save electricity.',
    },
    {
      'title': 'Recycle Right',
      'body': 'Rinsing bottles before recycling keeps the whole batch clean.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _tips.length,
      itemBuilder: (context, index) {
        final tip = _tips[index];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.eco_outlined),
            title: Text(tip['title']!),
            subtitle: Text(tip['body']!),
          ),
        );
      },
    );
  }
}
