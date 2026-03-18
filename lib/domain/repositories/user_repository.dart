import '../entities/user.dart';
import '../../core/errors/failures.dart';

/// Абстрактный репозиторий для работы с пользователями
/// Определяет контракт для всех операций с пользователями
abstract class UserRepository {
  /// Получение списка всех пользователей
  /// Возвращает [Either] с ошибкой слева или списком пользователей справа
  Future<Result<List<User>, Failure>> getUsers();

  /// Получение пользователя по ID
  /// Возвращает [Either] с ошибкой слева или пользователем справа
  Future<Result<User, Failure>> getUserById(String id);

  /// Создание нового пользователя
  /// Возвращает [Either] с ошибкой слева или созданным пользователем справа
  Future<Result<User, Failure>> createUser(User user);

  /// Обновление существующего пользователя
  /// Возвращает [Either] с ошибкой слева или обновленным пользователем справа
  Future<Result<User, Failure>> updateUser(User user);

  /// Удаление пользователя по ID
  /// Возвращает [Either] с ошибкой слева или true справа в случае успеха
  Future<Result<bool, Failure>> deleteUser(String id);
}

/// Вспомогательный класс для представления результата операции
/// Используется вместо Either для простоты
class Result<T, E> {
  final T? _value;
  final E? _error;
  final bool _isSuccess;

  const Result._(this._value, this._error, this._isSuccess);

  /// Создание успешного результата
  factory Result.success(T value) => Result._(value, null, true);

  /// Создание результата с ошибкой
  factory Result.failure(E error) => Result._(null, error, false);

  /// Проверка успешности результата
  bool get isSuccess => _isSuccess;

  /// Проверка на наличие ошибки
  bool get isFailure => !_isSuccess;

  /// Получение значения если результат успешный
  /// В противном случае бросает исключение
  T get value => _value!;

  /// Получение ошибки если результат неуспешный
  /// В противном случае бросает исключение
  E get error => _error!;

  /// Преобразование успешного результата с помощью функции
  Result<R, E> map<R>(R Function(T value) mapper) {
    if (isSuccess) {
      final value = _value;
      if (value != null) {
        return Result.success(mapper(value));
      }
      throw StateError('Result is success but value is null');
    }
    final error = _error;
    if (error != null) {
      return Result.failure(error);
    }
    throw StateError('Result is failure but error is null');
  }

  /// Метод fold для обработки результата
  /// Выполняет одну из двух функций в зависимости от состояния результата
  R fold<R>(R Function(E error) onError, R Function(T value) onSuccess) {
    if (isSuccess) {
      final value = _value;
      if (value != null) {
        return onSuccess(value);
      }
      throw StateError('Result is success but value is null');
    } else {
      final error = _error;
      if (error != null) {
        return onError(error);
      }
      throw StateError('Result is failure but error is null');
    }
  }

  @override
  String toString() =>
      isSuccess ? 'Result.success($_value)' : 'Result.failure($_error)';
}
