import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sqflite/sqflite.dart';

import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'core/utils/database_helper.dart';
import 'data/datasources/auth_local_datasource.dart';
import 'data/datasources/auth_remote_datasource.dart';
import 'data/datasources/users_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/users_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/users_repository.dart';
import 'domain/usecases/auth/get_cached_user.dart';
import 'domain/usecases/auth/google_sign_in_usecase.dart';
import 'domain/usecases/auth/sign_out_usecase.dart';
import 'domain/usecases/users/create_user_usecase.dart';
import 'domain/usecases/users/delete_user_usecase.dart';
import 'domain/usecases/users/get_user_usecase.dart';
import 'domain/usecases/users/get_users_usecase.dart';
import 'domain/usecases/users/update_user_usecase.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/connectivity/connectivity_bloc.dart';
import 'presentation/bloc/users/users_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External dependencies
  final database = await DatabaseHelper.instance.database;
  sl.registerLazySingleton<Database>(() => database);

  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => GoogleSignIn());

  // Core
  sl.registerLazySingleton<DioClient>(() => DioClient(sl()));
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // Data sources
  sl.registerLazySingleton<AuthLocalDataSource>(
        () => AuthLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<UsersRemoteDataSource>(
        () => UsersRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  sl.registerLazySingleton<UsersRepository>(
        () => UsersRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GoogleSignInUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));
  sl.registerLazySingleton(() => GetCachedUser(sl()));
  sl.registerLazySingleton(() => GetUsersUseCase(sl()));
  sl.registerLazySingleton(() => GetUserUseCase(sl()));
  sl.registerLazySingleton(() => CreateUserUseCase(sl()));
  sl.registerLazySingleton(() => UpdateUserUseCase(sl()));
  sl.registerLazySingleton(() => DeleteUserUseCase(sl()));

  // Blocs
  sl.registerFactory(
        () => AuthBloc(
      googleSignInUseCase: sl(),
      signOutUseCase: sl(),
      getCachedUser: sl(),
    ),
  );
  sl.registerFactory(() => ConnectivityBloc(sl()));
  sl.registerFactory(
        () => UsersBloc(
      getUsersUseCase: sl(),
      getUserUseCase: sl(),
      createUserUseCase: sl(),
      updateUserUseCase: sl(),
      deleteUserUseCase: sl(),
    ),
  );
}// TODO Implement this library.