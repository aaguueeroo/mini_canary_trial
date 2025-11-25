import 'dart:async';
import 'package:mini_canary_trial/config/constants/app_constants.dart';
import 'package:mini_canary_trial/db/mock_user_data.dart';
import 'package:mini_canary_trial/src/user_list/user_list_view_model.dart';
import 'package:mini_canary_trial/src/user_profile/user_profile_view_model.dart';

class UserDAL {
  UserDAL._();

  static Future<List<UserListViewModel>> fetchAllUsers() async {
    await Future.delayed(
      Duration(milliseconds: AppConstants.apiCallDelayDuration),
    );
    return MockUserData.users
        .map((userJson) => UserListViewModel.fromJson(userJson))
        .toList();
  }

  static Future<UserProfileViewModel?> fetchUserById(String userId) async {
    print('DEBUG: fetchUserById called with userId: "$userId" (type: ${userId.runtimeType})');
    await Future.delayed(
      Duration(milliseconds: AppConstants.apiCallDelayDuration),
    );
    print('DEBUG: MockUserData.users count: ${MockUserData.users.length}');
    for (int i = 0; i < MockUserData.users.length; i++) {
      final userJson = MockUserData.users[i];
      final userJsonId = userJson['id'];
      print('DEBUG: Checking user[$i]: id="$userJsonId" (type: ${userJsonId.runtimeType}), matches: ${userJsonId == userId}');
      if (userJson['id'] == userId) {
        print('DEBUG: Found matching user! Creating UserProfileViewModel...');
        return UserProfileViewModel.fromJson(userJson);
      }
    }
    print('DEBUG: No matching user found for userId: "$userId"');
    return null;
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
}

