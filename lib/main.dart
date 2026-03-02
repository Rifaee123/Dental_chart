import 'package:diagnosis_and_treatment/features/settings/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'injection_container.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';
import 'features/patients/presentation/pages/patients_page.dart';
import 'features/patients/presentation/pages/patient_details_page.dart';
import 'features/patients/presentation/bloc/patient_bloc.dart';
import 'features/patients/domain/entities/patient.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => di.sl<AuthBloc>()),
        BlocProvider<PatientBloc>(create: (_) => di.sl<PatientBloc>()),
        BlocProvider<SettingsCubit>(create: (_) => di.sl<SettingsCubit>()),
      ],
      child: MaterialApp(
        title: 'DentsSoftware Dashboard',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        initialRoute: '/dashboard',
        routes: {
          '/dashboard': (context) => const DashboardPage(),
          '/patients': (context) => const PatientsPage(),
          '/patient-details': (context) {
            final patient =
                ModalRoute.of(context)?.settings.arguments as Patient?;
            return PatientDetailsPage(patient: patient);
          },
        },
      ),
    );
  }
}
