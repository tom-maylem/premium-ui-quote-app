import 'package:flutter/material.dart';
import '../../presentation/pages/main_page.dart';
import '../../presentation/pages/settings_page.dart';
import '../../presentation/pages/category_page.dart';
import '../../presentation/pages/login_page.dart';
import '../../presentation/pages/signup_page.dart';

class AppRoutes {
  static const String main = '/main';
  static const String settings = '/settings';
  static const String category = '/category';
  static const String login = '/login';
  static const String signup = '/signup';

  static Map<String, WidgetBuilder> get routes => {
    main: (context) => const MainPage(),
    settings: (context) => const SettingsPage(),
    category: (context) => const CategoryPage(),
    login: (context) => const LoginPage(),
    signup: (context) => const SignupPage(),
  };

  static String get initialRoute => main;
}
