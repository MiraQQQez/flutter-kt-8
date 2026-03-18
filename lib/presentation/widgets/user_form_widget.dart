import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user.dart';
import '../bloc/user_bloc.dart';
import '../bloc/user_event.dart';

/// Виджет формы для добавления/редактирования пользователя
class UserFormWidget extends StatefulWidget {
  final User? user; // Если null, то это форма добавления

  const UserFormWidget({super.key, this.user});

  @override
  State<UserFormWidget> createState() => _UserFormWidgetState();
}

class _UserFormWidgetState extends State<UserFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _avatarController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Если пользователь передан, заполняем поля формы
    if (widget.user != null) {
      _nameController.text = widget.user!.name;
      _emailController.text = widget.user!.email;
      _avatarController.text = widget.user!.avatar ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _avatarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.user != null;

    return AlertDialog(
      title: Text(isEditing
          ? 'Редактирование пользователя'
          : 'Добавление пользователя'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Поле для имени
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Имя',
                hintText: 'Введите имя пользователя',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Пожалуйста, введите имя';
                }
                if (value.trim().length < 2) {
                  return 'Имя должно содержать минимум 2 символа';
                }
                return null;
              },
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            // Поле для email
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'Введите email пользователя',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Пожалуйста, введите email';
                }
                if (!value.contains('@')) {
                  return 'Пожалуйста, введите корректный email';
                }
                return null;
              },
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),

            // Поле для URL аватара (опционально)
            TextFormField(
              controller: _avatarController,
              decoration: const InputDecoration(
                labelText: 'URL аватара (опционально)',
                hintText: 'Введите URL изображения',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.image),
              ),
              validator: (value) {
                if (value != null && value.trim().isNotEmpty) {
                  // Простая проверка URL
                  if (!value.startsWith('http://') &&
                      !value.startsWith('https://')) {
                    return 'URL должен начинаться с http:// или https://';
                  }
                }
                return null;
              },
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _saveUser(context),
            ),
          ],
        ),
      ),
      actions: [
        // Кнопка отмены
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Отмена'),
        ),

        // Кнопка сохранения
        ElevatedButton(
          onPressed: () => _saveUser(context),
          child: Text(isEditing ? 'Сохранить' : 'Добавить'),
        ),
      ],
    );
  }

  /// Сохранение пользователя
  void _saveUser(BuildContext context) {
    // Валидация формы
    if (_formKey.currentState!.validate()) {
      // Создание или обновление пользователя
      final user = User(
        id: widget.user?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        avatar: _avatarController.text.trim().isEmpty
            ? null
            : _avatarController.text.trim(),
        createdAt: widget.user?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Отправка события в BLoC
      if (widget.user != null) {
        context.read<UserBloc>().add(UpdateUserEvent(user));
      } else {
        context.read<UserBloc>().add(CreateUserEvent(user));
      }

      // Закрытие диалога
      Navigator.of(context).pop();

      // Показ сообщения об успехе
      _showSuccessMessage(
          context,
          widget.user != null
              ? 'Пользователь обновлен'
              : 'Пользователь добавлен');
    }
  }

  /// Показ сообщения об успехе
  void _showSuccessMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
