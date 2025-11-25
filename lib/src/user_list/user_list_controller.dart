import 'package:flutter/foundation.dart';
import 'package:mini_canary_trial/dal/user_dal.dart';
import 'package:mini_canary_trial/src/user_list/user_list_view_model.dart';

class UserListController extends ChangeNotifier {
  List<UserListViewModel> _users = [];
  bool _isLoading = true;
  String? _errorMessage;

  List<UserListViewModel> get users => _users;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final usersData = await UserDAL.fetchAvailableUsers();
      _users = usersData
          .map((user) => UserListViewModel.fromJson(user))
          .toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load users: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  UserListViewModel? getUserById(String userId) {
    try {
      return _users.firstWhere((u) => u.id == userId);
    } catch (e) {
      return null;
    }
  }

  Future<bool> matchWithUser(String userId) async {
    try {
      await UserDAL.matchWithUser(userId);
      return true;
    } catch (e) {
      throw Exception('Failed to match: ${e.toString()}');
    }
  }
}

