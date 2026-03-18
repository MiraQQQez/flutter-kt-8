import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/user_bloc.dart';
import '../bloc/user_event.dart';
import '../widgets/user_list_widget.dart';
import '../widgets/user_form_widget.dart';

/// Главная страница приложения
/// Отображает список пользователей и управляет состоянием
class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Clean Architecture'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Кнопка обновления списка
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<UserBloc>().add(LoadUsersEvent());
            },
            tooltip: 'Обновить список',
          ),
        ],
      ),
      body: const UserListWidget(),
      // FloatingActionButton для быстрого добавления
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddUserDialog(context),
        tooltip: 'Добавить пользователя',
        child: const Icon(Icons.add),
      ),
    );
  }

  /// Показ диалога добавления пользователя
  void _showAddUserDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const UserFormWidget(),
    );
  }
}
