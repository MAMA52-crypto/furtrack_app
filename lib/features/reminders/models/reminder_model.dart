import 'package:hive/hive.dart';

part 'reminder_model.g.dart';

@HiveType(typeId: 4)
class ReminderModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String petId;

  @HiveField(2)
  final String healthRecordId; // optional link to health record

  @HiveField(3)
  final String title;

  @HiveField(4)
  final DateTime dueDate;

  @HiveField(5)
  final bool isEnabled;

  ReminderModel({
    required this.id,
    required this.petId,
    required this.healthRecordId,
    required this.title,
    required this.dueDate,
    this.isEnabled = true,
  });

  ReminderModel copyWith({
    String? id,
    String? petId,
    String? healthRecordId,
    String? title,
    DateTime? dueDate,
    bool? isEnabled,
  }) {
    return ReminderModel(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      healthRecordId: healthRecordId ?? this.healthRecordId,
      title: title ?? this.title,
      dueDate: dueDate ?? this.dueDate,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  @override
  String toString() {
    return 'ReminderModel(id: $id, petId: $petId, title: $title, dueDate: $dueDate, isEnabled: $isEnabled)';
  }
}
