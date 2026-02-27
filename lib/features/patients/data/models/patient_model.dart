import '../../domain/entities/patient.dart';

class PatientModel extends Patient {
  const PatientModel({
    required super.id,
    required super.registrationNo,
    required super.name,
    required super.age,
    required super.gender,
    required super.checkedInTo,
    required super.checkedInBy,
    required super.treatmentType,
    required super.status,
    required super.date,
    required super.time,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id'],
      registrationNo: json['registrationNo'],
      name: json['name'],
      age: json['age'],
      gender: json['gender'],
      checkedInTo: json['checkedInTo'],
      checkedInBy: json['checkedInBy'],
      treatmentType: json['treatmentType'],
      status: json['status'],
      date: DateTime.parse(json['date']),
      time: json['time'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'registrationNo': registrationNo,
      'name': name,
      'age': age,
      'gender': gender,
      'checkedInTo': checkedInTo,
      'checkedInBy': checkedInBy,
      'treatmentType': treatmentType,
      'status': status,
      'date': date.toIso8601String(),
      'time': time,
    };
  }
}
