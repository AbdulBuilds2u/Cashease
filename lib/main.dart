import 'package:flutter/material.dart';

import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/splash_page.dart';
import 'pages/transfer_friend_page.dart';
import 'pages/transfer_page.dart';
import 'pages/transfer_success_page.dart';

void main() {
  runApp(const CashEaseApp());
}

class CashEaseApp extends StatelessWidget {
  const CashEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CashEase',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C14A8)),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashPage(),
      routes: {
        '/signup': (_) => const SignupPage(),
        '/login': (_) => const LoginPage(),
        '/home': (_) => const HomePage(),
        '/transfer': (_) => const TransferPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/transfer-friend') {
          final recipient = settings.arguments as String;
          return MaterialPageRoute(
            builder: (_) => TransferFriendPage(recipient: recipient),
          );
        }
        if (settings.name == '/transfer-success') {
          final arguments = settings.arguments as Map<String, String>;
          return MaterialPageRoute(
            builder: (_) => TransferSuccessPage(
              recipient: arguments['recipient']!,
              amount: arguments['amount']!,
              note: arguments['note'] ?? '',
            ),
          );
        }
        return null;
      },
    );
  }
}
