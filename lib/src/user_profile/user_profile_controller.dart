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
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final userData = await UserDAL.getUserById(userId);
      if (userData != null) {
        _user = UserProfileViewModel.fromJson(userData);
      } else {
        _errorMessage = 'User not found';
      }
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load user: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }
}

