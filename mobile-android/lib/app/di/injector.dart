import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/storage/token_storage.dart';
import '../../core/theme/theme_controller.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import 'package:aplicatie_android/features/parking/data/datasources/parking_remote_data_source.dart';
import 'package:aplicatie_android/features/parking/data/repositories/parking_repository_impl.dart';
import 'package:aplicatie_android/features/parking/domain/repositories/parking_repository.dart';
import 'package:aplicatie_android/features/parking/domain/usecases/get_parking_status_usecase.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // externals
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => const FlutterSecureStorage());
  sl.registerLazySingleton(() => TokenStorage(sl<FlutterSecureStorage>()));
  // data
  sl.registerLazySingleton(() => AuthRemoteDataSource(sl<http.Client>()));
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(sl<AuthRemoteDataSource>(), sl<TokenStorage>()),
  );
  // usecases
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => RegisterUseCase(sl<AuthRepository>()));
  // parking
  sl.registerLazySingleton(() => ParkingRemoteDataSource(sl()));
  sl.registerLazySingleton<ParkingRepository>(() => ParkingRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetParkingStatusUseCase(sl()));

  sl.registerSingleton<ThemeController>(ThemeController());
  await sl<ThemeController>().load();
}