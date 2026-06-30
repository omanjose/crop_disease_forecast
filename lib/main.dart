import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'bloc/auth/auth_bloc.dart';
import 'bloc/auth/auth_event.dart';
import 'bloc/forecast/forecast_bloc.dart';
import 'bloc/weather/weather_bloc.dart';
import 'repositories/auth_repository.dart';
import 'repositories/forecast_repository.dart';
import 'repositories/weather_repository.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await StorageService.init();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => AuthRepository()),
        RepositoryProvider(create: (context) => ForecastRepository()),
        RepositoryProvider(create: (context) => WeatherRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: context.read<AuthRepository>(),
            )..add(CheckAuthStatus()),
          ),
          BlocProvider(
            create: (context) => ForecastBloc(
              forecastRepository: context.read<ForecastRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => WeatherBloc(
              weatherRepository: context.read<WeatherRepository>(),
            ),
          ),
        ],
        child: const CropDiseaseApp(),
      ),
    ),
  );
}