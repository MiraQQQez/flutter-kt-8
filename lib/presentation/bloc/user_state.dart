import '../../domain/entities/user.dart';
import '../../core/errors/failures.dart';

/// Базовый класс для всех состояний User BLoC
abstract class UserState {
  const UserState();
  
  @override
  bool operator ==(Object other) => identical(this, other) || other is UserState;

  @override
  int get hashCode => runtimeType.hashCode;
}

/// Начальное состояние
class UserInitial extends UserState {
  const UserInitial();
}

/// Состояние загрузки
class UserLoading extends UserState {
  const UserLoading();
}

/// Состояние с загруженным списком пользователей
class UsersLoaded extends UserState {
  final List<User> users;
  final User? selectedUser;

  const UsersLoaded({required this.users, this.selectedUser});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersLoaded &&
          runtimeType == other.runtimeType &&
          users == other.users &&
          selectedUser == other.selectedUser;

  @override
  int get hashCode => users.hashCode ^ selectedUser.hashCode;
}

/// Состояние с загруженным пользователем
class UserLoaded extends UserState {
  final User user;

  const UserLoaded(this.user);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserLoaded &&
          runtimeType == other.runtimeType &&
          user == other.user;

  @override
  int get hashCode => user.hashCode;
}

/// Состояние ошибки
class UserError extends UserState {
  final Failure failure;
  final String? userId;

  const UserError(this.failure, {this.userId});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserError &&
          runtimeType == other.runtimeType &&
          failure == other.failure &&
          userId == other.userId;

  @override
  int get hashCode => failure.hashCode ^ userId.hashCode;
}

/// Состояние успешного выполнения операции
class UserOperationSuccess extends UserState {
  final String message;
  final User? user;
  final List<User>? users;

  const UserOperationSuccess(this.message, {this.user, this.users});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserOperationSuccess &&
          runtimeType == other.runtimeType &&
          message == other.message &&
          user == other.user &&
          users == other.users;

  @override
  int get hashCode => message.hashCode ^ user.hashCode ^ users.hashCode;
}
