import 'package:get_it/get_it.dart';

import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/user_usecases.dart';
import '../../data/datasources/user_remote_datasource.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../presentation/bloc/user_bloc.dart';

/// Глобальный экземпляр GetIt для dependency injection
final getIt = GetIt.instance;

/// Конфигурация dependency injection
Future<void> configureDependencies() async {
  // Регистрация удаленного источника данных
  getIt.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(),
  );

  // Регистрация репозитория пользователей
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(remoteDataSource: getIt<UserRemoteDataSource>()),
  );

  // Регистрация use cases
  getIt.registerLazySingleton<GetUsersUseCase>(
    () => GetUsersUseCase(getIt<UserRepository>()),
  );

  getIt.registerLazySingleton<GetUserByIdUseCase>(
    () => GetUserByIdUseCase(getIt<UserRepository>()),
  );

  getIt.registerLazySingleton<CreateUserUseCase>(
    () => CreateUserUseCase(getIt<UserRepository>()),
  );

  getIt.registerLazySingleton<UpdateUserUseCase>(
    () => UpdateUserUseCase(getIt<UserRepository>()),
  );

  getIt.registerLazySingleton<DeleteUserUseCase>(
    () => DeleteUserUseCase(getIt<UserRepository>()),
  );

  // Регистрация User BLoC
  getIt.registerLazySingleton<UserBloc>(
    () => UserBloc(
      getUsersUseCase: getIt<GetUsersUseCase>(),
      getUserByIdUseCase: getIt<GetUserByIdUseCase>(),
      createUserUseCase: getIt<CreateUserUseCase>(),
      updateUserUseCase: getIt<UpdateUserUseCase>(),
      deleteUserUseCase: getIt<DeleteUserUseCase>(),
    ),
  );
}
