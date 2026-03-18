import '../../domain/entities/user.dart';

/// Базовый класс для всех событий User BLoC
abstract class UserEvent {}

/// Событие для загрузки списка пользователей
class LoadUsersEvent extends UserEvent {}

/// Событие для загрузка пользователя по ID
class LoadUserByIdEvent extends UserEvent {
  final String userId;

  LoadUserByIdEvent(this.userId);
}

/// Событие для создания нового пользователя
class CreateUserEvent extends UserEvent {
  final User user;

  CreateUserEvent(this.user);
}

/// Событие для обновления пользователя
class UpdateUserEvent extends UserEvent {
  final User user;

  UpdateUserEvent(this.user);
}

/// Событие для удаления пользователя
class DeleteUserEvent extends UserEvent {
  final String userId;

  DeleteUserEvent(this.userId);
}

/// Событие для очистки ошибок
class ClearErrorEvent extends UserEvent {}

/// Событие для обновления выбранного пользователя
class UpdateSelectedUserEvent extends UserEvent {
  final User? user;

  UpdateSelectedUserEvent(this.user);
}
