import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// MEMBER 1 - Pets
import '../features/pets/ui/home_screen.dart';

// MEMBER 2 - Health
import '../features/health/ui/health_home_screen.dart';

// MEMBER 3 - Expences
import '../features/expenses/ui/expense_home_screen.dart';


class RootNavigation extends ConsumerStatefulWidget {
  const RootNavigation({super.key});

  @override
  ConsumerState<RootNavigation> createState() => _RootNavigationState();
}

class _RootNavigationState extends ConsumerState<RootNavigation> {
  int _index = 0;

  // Screens
  final List<Widget> _screens = const [
    HomeScreen(),          // Pets (Member 1)
    HealthHomeScreen(),    // Health (Member 2)
    ExpenseHomeScreen(),         // Expenses (Member 3)
    Placeholder(),         // Reminders (Member 4)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) {
          setState(() => _index = i);
        },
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
