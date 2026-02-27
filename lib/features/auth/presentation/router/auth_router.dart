import 'package:flutter/material.dart';
import '../pages/login_page.dart';

class AuthRouter {
  static void navigateToHome(BuildContext context) {
    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
    print("Navigating to Home");
  }

  static Route createRoute() {
    return MaterialPageRoute(builder: (_) => const LoginPage());
  }
}
