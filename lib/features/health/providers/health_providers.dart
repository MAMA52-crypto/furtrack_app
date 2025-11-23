import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/health_record.dart';
import '../data/health_data_source.dart';
import '../data/health_data_source_impl.dart';
import '../repository/health_repository.dart';
import '../repository/health_repository_impl.dart';
import '../controllers/health_controller.dart';

// BOX provider
final healthBoxProvider = Provider<Box<HealthRecord>>((ref) {
  return Hive.box<HealthRecord>('healthBox');
});

// Data source
final healthDataSourceProvider = Provider<HealthDataSource>((ref) {
  final box = ref.read(healthBoxProvider);
  return HealthDataSourceImpl(box);
});

// Repository
final healthRepositoryProvider = Provider<HealthRepository>((ref) {
  final ds = ref.read(healthDataSourceProvider);
  return HealthRepositoryImpl(ds);
});

// Controller (StateNotifier provider)
final healthControllerProvider =
    StateNotifierProvider<HealthController, HealthState>((ref) {
  final repo = ref.read(healthRepositoryProvider);
  return HealthController(repo);
});
