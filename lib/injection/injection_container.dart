import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/network/api_client.dart';
import '../core/network/local_storage_service.dart';
import '../core/network/network_info.dart';

// Auth
import '../features/auth/data/datasources/auth_local_datasource.dart';
import '../features/auth/data/datasources/auth_remote_datasource.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/usecases/login_usecase.dart';
import '../features/auth/domain/usecases/logout_usecase.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';

// Prompts
import '../features/prompts/data/datasources/prompts_remote_datasource.dart';
import '../features/prompts/data/repositories/prompts_repository_impl.dart';
import '../features/prompts/domain/repositories/prompts_repository.dart';
import '../features/prompts/domain/usecases/get_prompts_usecase.dart';
import '../features/prompts/presentation/bloc/prompts_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ==================== EXTERNAL ====================
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => const FlutterSecureStorage());
  sl.registerLazySingleton(() => InternetConnectionChecker());

  // ==================== CORE ====================
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(connectionChecker: sl()),
  );

  sl.registerLazySingleton(
    () => LocalStorageService(
      secureStorage: sl(),
      prefs: sl(),
    ),
  );

  sl.registerLazySingleton(() => ApiClient());

  // ==================== AUTH ====================
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(storageService: sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
      apiClient: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(repository: sl()));
  sl.registerLazySingleton(() => LogoutUseCase(repository: sl()));
  sl.registerLazySingleton(() => CheckAuthUseCase(repository: sl()));

  // BLoC
  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl(),
      logoutUseCase: sl(),
      checkAuthUseCase: sl(),
    ),
  );

  // ==================== PROMPTS ====================
  // Data source
  sl.registerLazySingleton<PromptsRemoteDataSource>(
    () => PromptsRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<PromptsRepository>(
    () => PromptsRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use case
  sl.registerLazySingleton(() => GetPromptsUseCase(repository: sl()));

  // BLoC
  sl.registerFactory(
    () => PromptsBloc(getPromptsUseCase: sl()),
  );
}
