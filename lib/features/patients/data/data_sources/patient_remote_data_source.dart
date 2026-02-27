import '../models/patient_model.dart';

abstract class PatientRemoteDataSource {
  Future<List<PatientModel>> getPatients();
}

class PatientRemoteDataSourceImpl implements PatientRemoteDataSource {
  @override
  Future<List<PatientModel>> getPatients() async {
    // Implementation for fetching patients from API
    return [];
  }
}
