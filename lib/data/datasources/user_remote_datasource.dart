import '../models/user_model.dart';
import '../../core/errors/failures.dart';

/// Абстрактный класс для удаленного источника данных пользователей
/// Определяет контракт для работы с сетевыми запросами
abstract class UserRemoteDataSource {
  /// Получение списка всех пользователей из удаленного источника
  Future<List<UserModel>> getUsers();

  /// Получение пользователя по ID из удаленного источника
  Future<UserModel> getUserById(String id);

  /// Создание нового пользователя в удаленном источнике
  Future<UserModel> createUser(UserModel user);

  /// Обновление существующего пользователя в удаленном источнике
  Future<UserModel> updateUser(UserModel user);

  /// Удаление пользователя по ID в удаленном источнике
  Future<bool> deleteUser(String id);
}

/// Реализация удаленного источника данных пользователей
/// Работает с HTTP API
class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  // В реальном приложении здесь был бы HTTP клиент
  // Для примера используем мок данные

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      // Имитация сетевого запроса
      await Future.delayed(const Duration(seconds: 1));

      // Мок данные пользователей
      return [
        UserModel(
          id: '1',
          name: 'Иван Иванов',
          email: 'ivan@example.com',
          avatar: 'https://picsum.photos/seed/user1/200/200.jpg',
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
          updatedAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
        UserModel(
          id: '2',
          name: 'Мария Петрова',
          email: 'maria@example.com',
          avatar: 'https://picsum.photos/seed/user2/200/200.jpg',
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
          updatedAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        UserModel(
          id: '3',
          name: 'Алексей Сидоров',
          email: 'alex@example.com',
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
          updatedAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];
    } catch (e) {
      throw ServerFailure('Ошибка при загрузке пользователей: $e');
    }
  }

  @override
  Future<UserModel> getUserById(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final users = await getUsers();
      final user = users.firstWhere(
        (user) => user.id == id,
        orElse: () => throw ServerFailure('Пользователь с ID $id не найден'),
      );

      return user;
    } catch (e) {
      if (e is ServerFailure) rethrow;
      throw ServerFailure('Ошибка при загрузке пользователя: $e');
    }
  }

  @override
  Future<UserModel> createUser(UserModel user) async {
    try {
      await Future.delayed(const Duration(milliseconds: 800));

      // В реальном приложении здесь был бы POST запрос
      // Для примера просто возвращаем пользователя с новым ID
      final newUser = user.copyWith(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      return newUser;
    } catch (e) {
      throw ServerFailure('Ошибка при создании пользователя: $e');
    }
  }

  @override
  Future<UserModel> updateUser(UserModel user) async {
    try {
      await Future.delayed(const Duration(milliseconds: 800));

      // В реальном приложении здесь был бы PUT запрос
      final updatedUser = user.copyWith(updatedAt: DateTime.now());

      return updatedUser;
    } catch (e) {
      throw ServerFailure('Ошибка при обновлении пользователя: $e');
    }
  }

  @override
  Future<bool> deleteUser(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));

      // В реальном приложении здесь был бы DELETE запрос
      // Для примера просто возвращаем true
      return true;
    } catch (e) {
      throw ServerFailure('Ошибка при удалении пользователя: $e');
    }
  }
}
