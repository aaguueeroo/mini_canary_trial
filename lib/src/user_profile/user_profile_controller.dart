import 'package:flutter/foundation.dart';
import 'package:mini_canary_trial/dal/user_dal.dart';
import 'package:mini_canary_trial/src/user_profile/user_profile_view_model.dart';

class UserProfileController extends ChangeNotifier {
  UserProfileViewModel? _user;
  bool _isLoading = true;
  String? _errorMessage;

  UserProfileViewModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadUser(String userId) async {
    print('DEBUG: UserProfileController.loadUser called with userId: "$userId" (type: ${userId.runtimeType})');
    _isLoading = true;
    _errorMessage = null;
    _user = null;
    notifyListeners();

    try {
      _user = await UserDAL.fetchUserById(userId);
      print('DEBUG: UserProfileController received user: ${_user != null ? "found (id: ${_user!.id})" : "null"}');
      if (_user == null) {
        _errorMessage = 'User not found';
        print('DEBUG: Setting error message: User not found');
      }
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      print('DEBUG: Exception in loadUser: $e');
      _errorMessage = 'Failed to load user: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }
}

