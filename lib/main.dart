import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'theme/theme.dart';
import 'features/pets/hive/hive_registry.dart';
import 'features/pets/models/pet_model.dart';
import 'navigation/bottom_nav.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive local DB
  await Hive.initFlutter();

  // Register all adapters in your registry
  await registerHiveAdapters();

  // OPEN BOXES
  await Hive.openBox<PetModel>('petsBox');

  // Wrap with ProviderScope for Riverpod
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
