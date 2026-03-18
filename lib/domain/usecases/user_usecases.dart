import '../entities/user.dart';
import '../repositories/user_repository.dart';
import '../../core/errors/failures.dart';

/// Базовый класс для всех use cases
/// Параметризован типом входных данных и типа результата
abstract class UseCase<T, Params> {
  /// Выполнение use case
  Future<Result<T, Failure>> call(Params params);
}

/// Параметры для use case, которые не требуют входных данных
class NoParams {
  const NoParams();
}

/// Use case для получения списка всех пользователей
class GetUsersUseCase implements UseCase<List<User>, NoParams> {
  final UserRepository repository;

  GetUsersUseCase(this.repository);

  @override
  Future<Result<List<User>, Failure>> call(NoParams params) async {
    return await repository.getUsers();
  }
}

/// Use case для получения пользователя по ID
class GetUserByIdUseCase implements UseCase<User, String> {
  final UserRepository repository;

  GetUserByIdUseCase(this.repository);

  @override
  Future<Result<User, Failure>> call(String userId) async {
    if (userId.isEmpty) {
      return Result.failure(
          const ValidationFailure('ID пользователя не может быть пустым'));
    }
    return await repository.getUserById(userId);
  }
}

/// Use case для создания нового пользователя
class CreateUserUseCase implements UseCase<User, User> {
  final UserRepository repository;

  CreateUserUseCase(this.repository);

  @override
  Future<Result<User, Failure>> call(User user) async {
    // Валидация данных пользователя
    if (user.name.isEmpty) {
      return Result.failure(
          const ValidationFailure('Имя пользователя не может быть пустым'));
    }
    if (user.email.isEmpty) {
      return Result.failure(
          const ValidationFailure('Email пользователя не может быть пустым'));
    }
    if (!user.email.contains('@')) {
      return Result.failure(
          const ValidationFailure('Email имеет некорректный формат'));
    }

    return await repository.createUser(user);
  }
}

/// Use case для обновления пользователя
class UpdateUserUseCase implements UseCase<User, User> {
  final UserRepository repository;

  UpdateUserUseCase(this.repository);

  @override
  Future<Result<User, Failure>> call(User user) async {
    // Валидация данных пользователя
    if (user.name.isEmpty) {
      return Result.failure(
          const ValidationFailure('Имя пользователя не может быть пустым'));
    }
    if (user.email.isEmpty) {
      return Result.failure(
          const ValidationFailure('Email пользователя не может быть пустым'));
    }
    if (!user.email.contains('@')) {
      return Result.failure(
          const ValidationFailure('Email имеет некорректный формат'));
    }

    return await repository.updateUser(user);
  }
}

/// Use case для удаления пользователя
class DeleteUserUseCase implements UseCase<bool, String> {
  final UserRepository repository;

  DeleteUserUseCase(this.repository);

  @override
  Future<Result<bool, Failure>> call(String userId) async {
    if (userId.isEmpty) {
      return Result.failure(
          const ValidationFailure('ID пользователя не может быть пустым'));
    }
    return await repository.deleteUser(userId);
  }
}
