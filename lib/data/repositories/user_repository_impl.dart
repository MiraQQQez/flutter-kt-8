import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_datasource.dart';
import '../models/user_model.dart';
import '../../core/errors/failures.dart';

/// Реализация репозитория пользователей
/// Связывает доменный слой с слоем данных
class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<List<User>, Failure>> getUsers() async {
    try {
      final userModels = await remoteDataSource.getUsers();
      final users = userModels.map((model) => model.toEntity()).toList();
      return Result.success(users);
    } on ServerFailure catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(UnknownFailure('Неизвестная ошибка при загрузке пользователей: $e'));
    }
  }

  @override
  Future<Result<User, Failure>> getUserById(String id) async {
    try {
      final userModel = await remoteDataSource.getUserById(id);
      final user = userModel.toEntity();
      return Result.success(user);
    } on ServerFailure catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(UnknownFailure('Неизвестная ошибка при загрузке пользователя: $e'));
    }
  }

  @override
  Future<Result<User, Failure>> createUser(User user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      final createdUserModel = await remoteDataSource.createUser(userModel);
      final createdUser = createdUserModel.toEntity();
      return Result.success(createdUser);
    } on ServerFailure catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(UnknownFailure('Неизвестная ошибка при создании пользователя: $e'));
    }
  }

  @override
  Future<Result<User, Failure>> updateUser(User user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      final updatedUserModel = await remoteDataSource.updateUser(userModel);
      final updatedUser = updatedUserModel.toEntity();
      return Result.success(updatedUser);
    } on ServerFailure catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(UnknownFailure('Неизвестная ошибка при обновлении пользователя: $e'));
    }
  }

  @override
  Future<Result<bool, Failure>> deleteUser(String id) async {
    try {
      final result = await remoteDataSource.deleteUser(id);
      return Result.success(result);
    } on ServerFailure catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(UnknownFailure('Неизвестная ошибка при удалении пользователя: $e'));
    }
  }
}
