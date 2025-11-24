import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'theme/theme.dart';

// PETS
import 'features/pets/hive/hive_registry.dart';
import 'features/pets/models/pet_model.dart';

// HEALTH
import 'features/health/models/health_record.dart';

// EXPENSES 
import 'features/expenses/models/expenses_model.dart';

// REMINDERS
import 'features/reminders/models/reminder_model.dart';
import 'core/notification_service.dart';

import 'navigation/bottom_nav.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  // REGISTER PET ADAPTERS
  await registerHiveAdapters();

  // HEALTH (typeId = 2)
  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(HealthRecordAdapter());
  }

  // EXPENSES (typeId = 3)
  if (!Hive.isAdapterRegistered(3)) {
    Hive.registerAdapter(ExpenseModelAdapter());
  }

  // REMINDERS (typeId = 4)
  if (!Hive.isAdapterRegistered(4)) {
    Hive.registerAdapter(ReminderModelAdapter());
  }

  // OPEN BOXES
  await Hive.openBox<PetModel>('petsBox');
  await Hive.openBox<HealthRecord>('healthBox');
  await Hive.openBox<ExpenseModel>('expensesBox');
  await Hive.openBox<ReminderModel>('remindersBox');

  // NOTIFICATION SERVICE INIT
  final notifications = NotificationService();
  await notifications.init();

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
