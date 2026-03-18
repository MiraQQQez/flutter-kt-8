/// Базовый класс для всех сущностей (Entities)
/// Сущности представляют бизнес-объекты доменной области
abstract class Entity {
  /// Уникальный идентификатор сущности
  final String id;

  const Entity(this.id);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Entity && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
