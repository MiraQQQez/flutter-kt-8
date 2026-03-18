import 'entity.dart';

/// Сущность пользователя
/// Представляет бизнес-объект пользователя в доменной области
class User extends Entity {
  final String name;
  final String email;
  final String? avatar;
  final DateTime createdAt;
  final DateTime updatedAt;

  const User({
    required String id,
    required this.name,
    required this.email,
    this.avatar,
    required this.createdAt,
    required this.updatedAt,
  }) : super(id);

  /// Создание копии пользователя с обновленными полями
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatar,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? super.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          super == other &&
          name == other.name &&
          email == other.email &&
          avatar == other.avatar &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode {
    return super.hashCode ^
        name.hashCode ^
        email.hashCode ^
        avatar.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }

  /// Получение ID пользователя
  String get userId => super.id;

  @override
  String toString() {
    return 'User{id: $userId, name: $name, email: $email, avatar: $avatar, createdAt: $createdAt, updatedAt: $updatedAt}';
  }
}
