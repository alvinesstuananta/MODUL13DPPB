import 'package:flutter/material.dart';
import '../mvc/auth/view/login_page.dart';
import '../mvc/auth/view/register_page.dart';
import '../mvc/posts/view/post_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case '/posts':
        return MaterialPageRoute(builder: (_) => const PostPage());
      default:
        return MaterialPageRoute(builder: (_) => const LoginPage());
    }
  }
}
