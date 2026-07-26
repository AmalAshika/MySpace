import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/theme_provider.dart';
import 'services/shared_pref_service.dart';
import 'screens/login_screen.dart';
import 'main_navigation.dart';
import 'themes/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<bool> _checkLogin() async {
    return await SharedPrefService().getLoginStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'MySpace',
          theme: AppTheme.lightTheme,
          darkTheme: ThemeData.dark(),
          themeMode: themeProvider.themeMode,

          home: FutureBuilder<bool>(
            future: _checkLogin(),
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (snapshot.data == true) {
                return const MainNavigation(
                  userName: 'User',
                  userEmail: 'user@example.com',
                  isLogin: true,
                );
              }

              return const LoginScreen();
            },
          ),
        );
      },
    );
  }
}