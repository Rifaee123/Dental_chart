import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/use_cases/get_patients_usecase.dart';
import 'patient_event.dart';
import 'patient_state.dart';

class PatientBloc extends Bloc<PatientEvent, PatientState> {
  final GetPatientsUseCase getPatientsUseCase;

  PatientBloc({required this.getPatientsUseCase}) : super(PatientInitial()) {
    on<GetPatientsRequested>(_onGetPatientsRequested);
  }

  Future<void> _onGetPatientsRequested(
    GetPatientsRequested event,
    Emitter<PatientState> emit,
  ) async {
    emit(PatientLoading());
    final result = await getPatientsUseCase(NoParams());
    result.fold(
      (failure) => emit(PatientError(failure.message)),
      (patients) => emit(PatientsLoaded(patients)),
    );
  }
}
