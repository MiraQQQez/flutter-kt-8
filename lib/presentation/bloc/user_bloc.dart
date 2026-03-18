import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/user_usecases.dart';
import '../../core/errors/failures.dart';
import 'user_event.dart';
import 'user_state.dart';

/// BLoC для управления состоянием пользователей
/// Обрабатывает события и обновляет состояние пользователей в приложении
class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUsersUseCase getUsersUseCase;
  final GetUserByIdUseCase getUserByIdUseCase;
  final CreateUserUseCase createUserUseCase;
  final UpdateUserUseCase updateUserUseCase;
  final DeleteUserUseCase deleteUserUseCase;

  UserBloc({
    required this.getUsersUseCase,
    required this.getUserByIdUseCase,
    required this.createUserUseCase,
    required this.updateUserUseCase,
    required this.deleteUserUseCase,
  }) : super(const UserInitial()) {
    // Регистрация обработчиков событий
    on<LoadUsersEvent>(_onLoadUsers);
    on<LoadUserByIdEvent>(_onLoadUserById);
    on<CreateUserEvent>(_onCreateUser);
    on<UpdateUserEvent>(_onUpdateUser);
    on<DeleteUserEvent>(_onDeleteUser);
    on<ClearErrorEvent>(_onClearError);
    on<UpdateSelectedUserEvent>(_onUpdateSelectedUser);
  }

  /// Обработчик события загрузки списка пользователей
  Future<void> _onLoadUsers(
    LoadUsersEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());

    final result = await getUsersUseCase(const NoParams());

    result.fold(
      (failure) => emit(UserError(failure)),
      (users) => emit(UsersLoaded(users: users)),
    );
  }

  /// Обработчик события загрузки пользователя по ID
  Future<void> _onLoadUserById(
    LoadUserByIdEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());

    final result = await getUserByIdUseCase(event.userId);

    result.fold(
      (failure) => emit(UserError(failure, userId: event.userId)),
      (user) => emit(UserLoaded(user)),
    );
  }

  /// Обработчик события создания пользователя
  Future<void> _onCreateUser(
    CreateUserEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());

    final result = await createUserUseCase(event.user);

    result.fold(
      (failure) => emit(UserError(failure)),
      (createdUser) {
        // После создания пользователя загружаем обновленный список
        add(LoadUsersEvent());
        emit(UserOperationSuccess(
          'Пользователь "${createdUser.name}" успешно создан',
          user: createdUser,
        ));
      },
    );
  }

  /// Обработчик события обновления пользователя
  Future<void> _onUpdateUser(
    UpdateUserEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());

    final result = await updateUserUseCase(event.user);

    result.fold(
      (failure) => emit(UserError(failure)),
      (updatedUser) {
        // После обновления пользователя загружаем обновленный список
        add(LoadUsersEvent());
        emit(UserOperationSuccess(
          'Пользователь "${updatedUser.name}" успешно обновлен',
          user: updatedUser,
        ));
      },
    );
  }

  /// Обработчик события удаления пользователя
  Future<void> _onDeleteUser(
    DeleteUserEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());

    final result = await deleteUserUseCase(event.userId);

    result.fold(
      (failure) => emit(UserError(failure, userId: event.userId)),
      (success) {
        if (success) {
          // После удаления пользователя загружаем обновленный список
          add(LoadUsersEvent());
          emit(const UserOperationSuccess('Пользователь успешно удален'));
        } else {
          emit(const UserError(
              ServerFailure('Не удалось удалить пользователя')));
        }
      },
    );
  }

  /// Обработчик события очистки ошибок
  Future<void> _onClearError(
    ClearErrorEvent event,
    Emitter<UserState> emit,
  ) async {
    // Если текущее состояние содержит ошибку, возвращаемся к начальному состоянию
    if (state is UserError) {
      emit(const UserInitial());
    }
  }

  /// Обработчик события обновления выбранного пользователя
  Future<void> _onUpdateSelectedUser(
    UpdateSelectedUserEvent event,
    Emitter<UserState> emit,
  ) async {
    if (state is UsersLoaded) {
      final currentState = state as UsersLoaded;
      emit(UsersLoaded(
        users: currentState.users,
        selectedUser: event.user,
      ));
    }
  }
}
