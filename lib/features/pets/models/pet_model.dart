import 'package:hive/hive.dart';

part 'pet_model.g.dart';

@HiveType(typeId: 1)
class PetModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String species;

  @HiveField(3)
  final String breed;

  @HiveField(4)
  final DateTime? birthdate;

  @HiveField(5)
  final String gender;

  @HiveField(6)
  final String notes;

  @HiveField(7)
  final String? photoPath;

  PetModel({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.birthdate,
    required this.gender,
    required this.notes,
    required this.photoPath,
  });

  PetModel copyWith({
    String? id,
    String? name,
    String? species,
    String? breed,
    DateTime? birthdate,
    String? gender,
    String? notes,
    String? photoPath,
  }) {
    return PetModel(
      id: id ?? this.id,
      name: name ?? this.name,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      notes: notes ?? this.notes,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is PetModel &&
        other.id == id &&
        other.name == name &&
        other.species == species &&
        other.breed == breed &&
        other.birthdate == birthdate &&
        other.gender == gender &&
        other.notes == notes &&
        other.photoPath == photoPath;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        species.hashCode ^
        breed.hashCode ^
        birthdate.hashCode ^
        gender.hashCode ^
        notes.hashCode ^
        photoPath.hashCode;
  }
}
