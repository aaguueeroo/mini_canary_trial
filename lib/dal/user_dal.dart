import 'dart:async';
import 'package:mini_canary_trial/config/constants/app_constants.dart';
import 'package:mini_canary_trial/db/mock_user_data.dart';

class UserDAL {
  UserDAL._();

  static Future<List<Map<String, dynamic>>> fetchAvailableUsers() async {
    await Future.delayed(
      Duration(milliseconds: AppConstants.apiCallDelayDuration),
    );
    return List<Map<String, dynamic>>.from(MockUserData.users);
  }

  static Future<Map<String, dynamic>> matchWithUser(String userId) async {
    await Future.delayed(
      Duration(milliseconds: AppConstants.matchingDelayDuration),
    );
    final user = MockUserData.users.firstWhere(
      (user) => user['id'] == userId,
      orElse: () => MockUserData.users[0],
    );
    return {
      'success': true,
      'matchedUser': user,
      'message': 'You matched with ${user['name']}!',
    };
  }

  static Future<Map<String, dynamic>?> getUserById(String userId) async {
    await Future.delayed(
      Duration(milliseconds: AppConstants.apiCallDelayDuration),
    );
    try {
      return MockUserData.users.firstWhere(
        (user) => user['id'] == userId,
      );
    } catch (e) {
      return null;
    }
  }
}

