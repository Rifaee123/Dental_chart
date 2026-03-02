import 'package:diagnosis_and_treatment/features/settings/settings_cubit.dart';
import 'package:get_it/get_it.dart';
import 'features/auth/data/data_sources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/use_cases/login_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/patients/data/data_sources/patient_remote_data_source.dart';
import 'features/patients/data/repositories/patient_repository_impl.dart';
import 'features/patients/domain/repositories/patient_repository.dart';
import 'features/patients/domain/use_cases/get_patients_usecase.dart';
import 'features/patients/presentation/bloc/patient_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Auth
  sl.registerFactory(() => AuthBloc(loginUseCase: sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  // Features - Patients
  sl.registerFactory(() => PatientBloc(getPatientsUseCase: sl()));
  sl.registerLazySingleton(() => GetPatientsUseCase(sl()));
  sl.registerLazySingleton<PatientRepository>(
    () => PatientRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<PatientRemoteDataSource>(
    () => PatientRemoteDataSourceImpl(),
  );

  sl.registerFactory(() => SettingsCubit());

  // Core
  // sl.registerLazySingleton(() => NetworkInfo(sl()));

  // External
  // sl.registerLazySingleton(() => Dio());
}
