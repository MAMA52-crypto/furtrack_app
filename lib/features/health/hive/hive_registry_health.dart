import 'package:hive_flutter/hive_flutter.dart';
import '../models/health_record.dart';

Future<void> registerHealthAdapter() async {
  Hive.registerAdapter(HealthRecordAdapter());
}
