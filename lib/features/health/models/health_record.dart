import 'package:hive/hive.dart';

part 'health_record.g.dart';

@HiveType(typeId: 2) // pick a unique typeId (PetModel used 1)
class HealthRecord extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String petId;

  @HiveField(2)
  final String type; // vaccine, checkup, medication, etc.

  @HiveField(3)
  final String title;

  @HiveField(4)
  final DateTime date;

  @HiveField(5)
  final DateTime? nextDue;

  @HiveField(6)
  final String notes;

  @HiveField(7)
  final String? photoPath; // optional attachment

  HealthRecord({
    required this.id,
    required this.petId,
    required this.type,
    required this.title,
    required this.date,
    this.nextDue,
    this.notes = '',
    this.photoPath,
  });

  HealthRecord copyWith({
    String? id,
    String? petId,
    String? type,
    String? title,
    DateTime? date,
    DateTime? nextDue,
    String? notes,
    String? photoPath,
  }) {
    return HealthRecord(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      type: type ?? this.type,
      title: title ?? this.title,
      date: date ?? this.date,
      nextDue: nextDue ?? this.nextDue,
      notes: notes ?? this.notes,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HealthRecord &&
        other.id == id &&
        other.petId == petId &&
        other.type == type &&
        other.title == title &&
        other.date == date &&
        other.nextDue == nextDue &&
        other.notes == notes &&
        other.photoPath == photoPath;
  }

  @override
  int get hashCode =>
      id.hashCode ^
      petId.hashCode ^
      type.hashCode ^
      title.hashCode ^
      date.hashCode ^
      (nextDue?.hashCode ?? 0) ^
      notes.hashCode ^
      (photoPath?.hashCode ?? 0);
}
