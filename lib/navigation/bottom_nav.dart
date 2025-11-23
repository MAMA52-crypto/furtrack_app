import 'package:flutter/material.dart';
import '../features/pets/ui/home_screen.dart';

// These feature files don't exist yet — use placeholders until members add them.

class RootNavigation extends StatefulWidget {
  const RootNavigation({super.key});

  @override
  State<RootNavigation> createState() => _RootNavigationState();
}

class _RootNavigationState extends State<RootNavigation> {
  int _index = 0;

  final List<Widget> _screens = const [
    HomeScreen(),     // Pets (Member 1)
    Placeholder(),    // Health (Member 2)
    Placeholder(),    // Expenses (Member 3)
    Placeholder(),    // Reminders (Member 4)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.pets),
            label: "Pets",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.health_and_safety),
            label: "Health",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Expenses",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Reminders",
          ),
        ],
      ),
    );
  }
}
