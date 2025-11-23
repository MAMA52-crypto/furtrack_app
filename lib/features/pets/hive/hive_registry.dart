import 'package:hive_flutter/hive_flutter.dart';
import '../models/pet_model.dart';

Future<void> registerHiveAdapters() async {
  Hive.registerAdapter(PetModelAdapter());
}
