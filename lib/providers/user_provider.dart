import 'package:drift_poc/data/mock_users.dart';
import 'package:drift_poc/database/app_database.dart';
import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  final AppDatabase _database;
  List<User> _users = [];
  bool _isLoading = false;

  UserProvider(this._database) {
    _loadUsers();
  }

  // Getters
  List<User> get users => _users;
  bool get isLoading => _isLoading;
  int get userCount => _users.length;

  /// Carrega todos os usuários do banco
  Future<void> _loadUsers() async {
    _isLoading = true;
    notifyListeners();

    _users = await _database.getAllUsers();

    _isLoading = false;
    notifyListeners();
  }

  /// Adiciona um usuário aleatório do mock
  Future<void> addRandomUser() async {
    try {
      _isLoading = true;
      notifyListeners();

      // Pega um usuário aleatório do mock
      final mockUser = MockUsers.getRandomUser();

      // Insere no banco
      await _database.insertUser(
        UsersCompanion.insert(name: mockUser['name']!, email: mockUser['email']!, phone: mockUser['phone']!),
      );

      // Recarrega a lista
      await _loadUsers();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      debugPrint('Erro ao adicionar usuário: $e');
    }
  }

  /// Remove um usuário por ID
  Future<void> removeUser(int id) async {
    try {
      await _database.deleteUser(id);
      await _loadUsers();
    } catch (e) {
      debugPrint('Erro ao remover usuário: $e');
    }
  }

  /// Limpa todos os usuários
  Future<void> clearAllUsers() async {
    try {
      for (final user in _users) {
        await _database.deleteUser(user.id);
      }
      await _loadUsers();
    } catch (e) {
      debugPrint('Erro ao limpar usuários: $e');
    }
  }

  @override
  void dispose() {
    _database.close();
    super.dispose();
  }
}
