import 'package:equatable/equatable.dart';

class Patient extends Equatable {
  final String id;
  final String registrationNo;
  final String name;
  final int age;
  final String gender;
  final String checkedInTo;
  final String checkedInBy;
  final String treatmentType;
  final String status;
  final DateTime date;
  final String time;

  const Patient({
    required this.id,
    required this.registrationNo,
    required this.name,
    required this.age,
    required this.gender,
    required this.checkedInTo,
    required this.checkedInBy,
    required this.treatmentType,
    required this.status,
    required this.date,
    required this.time,
  });

  @override
  List<Object?> get props => [id, registrationNo, name, age, gender, status];
}
