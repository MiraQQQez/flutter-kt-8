/// Базовый класс для всех ошибок в приложении
abstract class Failure {
  /// Сообщение об ошибке
  final String message;

  /// Код ошибки для дополнительной идентификации
  final String? code;

  const Failure(this.message, {this.code});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure &&
          runtimeType == other.runtimeType &&
          message == other.message &&
          code == other.code;

  @override
  int get hashCode => message.hashCode ^ code.hashCode;

  @override
  String toString() => 'Failure{message: $message, code: $code}';
}

/// Ошибка сервера
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code});
}

/// Ошибка сети (отсутствие подключения)
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.code});
}

/// Ошибка кэша
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

/// Ошибка валидации
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code});
}

/// Неизвестная ошибка
class UnknownFailure extends Failure {
  const UnknownFailure(super.message, {super.code});
}
