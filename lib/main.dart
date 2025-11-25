import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mini_canary_trial/config/theme/app_theme.dart';
import 'package:mini_canary_trial/src/user_list/user_list_controller.dart';
import 'package:mini_canary_trial/src/user_list/user_list_page.dart';
import 'package:mini_canary_trial/src/user_list/user_list_view_model.dart';
import 'package:mini_canary_trial/src/user_profile/user_profile_controller.dart';
import 'package:mini_canary_trial/src/user_profile/user_profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<UserListController>(
          create: (_) => UserListController(),
        ),
        ChangeNotifierProvider<UserProfileController>(
          create: (_) => UserProfileController(),
        ),
      ],
      child: MaterialApp(
        title: 'Language Learning App',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        debugShowCheckedModeBanner: false,
        home: const UserListPage(),
        routes: {
          '/profile': (context) {
            final arguments = ModalRoute.of(context)?.settings.arguments;
            if (arguments is UserListViewModel) {
              return UserProfilePage(user: arguments);
            }
            return const UserProfilePage();
          },
        },
      ),
    );
  }
}
