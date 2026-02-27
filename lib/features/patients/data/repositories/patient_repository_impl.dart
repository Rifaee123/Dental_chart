import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/patient.dart';
import '../../domain/repositories/patient_repository.dart';
import '../data_sources/patient_remote_data_source.dart';

class PatientRepositoryImpl implements PatientRepository {
  final PatientRemoteDataSource remoteDataSource;

  PatientRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Patient>>> getPatients() async {
    try {
      final List<Patient> remotePatients = await remoteDataSource.getPatients();
      return Right(remotePatients);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
