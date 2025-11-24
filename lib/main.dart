import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'theme/theme.dart';

// PETS
import 'features/pets/hive/hive_registry.dart';
import 'features/pets/models/pet_model.dart';

// HEALTH
import 'features/health/models/health_record.dart';

// EXPENSES (Member 3)
import 'features/expenses/models/expenses_model.dart';

import 'navigation/bottom_nav.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // HIVE INIT
  await Hive.initFlutter();

  // REGISTER ADAPTERS
  await registerHiveAdapters(); // Pets
  Hive.registerAdapter(HealthRecordAdapter()); // Health
  Hive.registerAdapter(ExpenseModelAdapter()); // Expenses (important!)

  // OPEN HIVE BOXES
  await Hive.openBox<PetModel>('petsBox');
  await Hive.openBox<HealthRecord>('healthBox');
  await Hive.openBox<ExpenseModel>('expensesBox'); // Expenses box

  // RUN APP WITH RIVERPOD
  runApp(const ProviderScope(child: FurTrackApp()));
}

class FurTrackApp extends StatelessWidget {
  const FurTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "FurTrack",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const RootNavigation(),
    );
  }
}
