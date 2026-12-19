// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// import 'firebase_options.dart';

// import 'pages/home_page.dart';
// import 'pages/login_page.dart';
// import 'pages/signup_page.dart';
// import 'pages/splash_page.dart';
// import 'pages/transfer_friend_page.dart';
// import 'pages/transfer_page.dart';
// import 'pages/transfer_success_page.dart';
// import 'pages/auth_choice_page.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   try {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );

//     runApp(const CashEaseApp());
//   } catch (error, stackTrace) {
//     debugPrint('Firebase Initialization Error: $error');
//     debugPrintStack(stackTrace: stackTrace);

//     runApp(
//       FirebaseErrorApp(error: error.toString()),
//     );
//   }
// }

// // Main CashEase App
// class CashEaseApp extends StatelessWidget {
//   const CashEaseApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'CashEase',

//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF6C14A8),
//         ),
//         scaffoldBackgroundColor: Colors.white,
//       ),

//       // Initial Screen
//       home: const SplashPage(),

//       // App Routes
//       routes: {
//         '/auth': (context) {
//           return StreamBuilder<User?>(
//             stream: FirebaseAuth.instance.authStateChanges(),
//             builder: (context, snapshot) {
//               if (snapshot.connectionState ==
//                   ConnectionState.waiting) {
//                 return const Scaffold(
//                   body: Center(
//                     child: CircularProgressIndicator(),
//                   ),
//                 );
//               }

//               if (snapshot.hasError) {
//                 return Scaffold(
//                   body: Center(
//                     child: Text(
//                       'Authentication Error: ${snapshot.error}',
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 );
//               }

//               if (snapshot.hasData) {
//                 return const HomePage();
//               }

//               return const AuthChoicePage();
//             },
//           );
//         },

//         '/signup': (context) => const SignupPage(),

//         '/login': (context) => const LoginPage(),

//         '/home': (context) => const HomePage(),

//         '/transfer': (context) => const TransferPage(),
//       },

//       // Routes With Arguments
//       onGenerateRoute: (settings) {
//         if (settings.name == '/transfer-friend') {
//           final recipient = settings.arguments as String;

//           return MaterialPageRoute(
//             builder: (context) {
//               return TransferFriendPage(
//                 recipient: recipient,
//               );
//             },
//           );
//         }

//         if (settings.name == '/transfer-success') {
//           final arguments =
//               settings.arguments as Map<String, String>;

//           return MaterialPageRoute(
//             builder: (context) {
//               return TransferSuccessPage(
//                 recipient: arguments['recipient']!,
//                 amount: arguments['amount']!,
//                 note: arguments['note'] ?? '',
//               );
//             },
//           );
//         }

//         return null;
//       },
//     );
//   }
// }

// // Firebase Initialization Error Screen
// class FirebaseErrorApp extends StatelessWidget {
//   final String error;

//   const FirebaseErrorApp({
//     super.key,
//     required this.error,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         body: Center(
//           child: Padding(
//             padding: const EdgeInsets.all(24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(
//                   Icons.error_outline,
//                   color: Colors.red,
//                   size: 65,
//                 ),
//                 const SizedBox(height: 20),
//                 const Text(
//                   'Firebase Initialization Failed',
//                   style: TextStyle(
//                     fontSize: 21,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 12),
//                 SelectableText(
//                   error,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';

import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/splash_page.dart';
import 'pages/transfer_friend_page.dart';
import 'pages/transfer_page.dart';
import 'pages/transfer_success_page.dart';
import 'pages/auth_choice_page.dart';

const Color goldColor = Color(0xFFD6B45D);
const Color backgroundColor = Color(0xFF101010);
const Color cardColor = Color(0xFF1C1C1C);
const Color primaryTextColor = Color(0xFFF5F5F5);
const Color mutedTextColor = Color(0xFF999999);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    runApp(const CashEaseApp());
  } catch (error, stackTrace) {
    debugPrint('Firebase Initialization Error: $error');
    debugPrintStack(stackTrace: stackTrace);

    runApp(
      FirebaseErrorApp(error: error.toString()),
    );
  }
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
        brightness: Brightness.dark,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: const ColorScheme.dark(
          primary: goldColor,
          secondary: goldColor,
          surface: cardColor,
          onPrimary: backgroundColor,
          onSecondary: backgroundColor,
          onSurface: primaryTextColor,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: backgroundColor,
          foregroundColor: primaryTextColor,
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: cardColor,
          hintStyle: const TextStyle(color: mutedTextColor),
          labelStyle: const TextStyle(color: mutedTextColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF33302A)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF33302A)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: goldColor, width: 1.5),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: goldColor,
            foregroundColor: backgroundColor,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: goldColor,
          ),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: goldColor,
        ),
      ),

      // Initial Screen
      home: const SplashPage(),

      // App Routes
      routes: {
        '/auth': (context) {
          return StreamBuilder<User?>(
            stream: FirebaseAuth.instance.authStateChanges(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const AuthLoadingScreen();
              }

              if (snapshot.hasError) {
                return Scaffold(
                  backgroundColor: backgroundColor,
                  body: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'Authentication Error:\n${snapshot.error}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              }

              if (snapshot.hasData) {
                return const HomePage();
              }

              return const AuthChoicePage();
            },
          );
        },

        '/signup': (context) => const SignupPage(),

        '/login': (context) => const LoginPage(),

        '/home': (context) => const HomePage(),

        '/transfer': (context) => const TransferPage(),
      },

      // Routes With Arguments
      onGenerateRoute: (settings) {
        if (settings.name == '/transfer-friend') {
          final recipient = settings.arguments as String;

          return MaterialPageRoute(
            builder: (context) {
              return TransferFriendPage(
                recipient: recipient,
              );
            },
          );
        }

        if (settings.name == '/transfer-success') {
          final arguments =
              settings.arguments as Map<String, String>;

          return MaterialPageRoute(
            builder: (context) {
              return TransferSuccessPage(
                recipient: arguments['recipient']!,
                amount: arguments['amount']!,
                note: arguments['note'] ?? '',
              );
            },
          );
        }

        return null;
      },
    );
  }
}

// Premium Loading Screen
class AuthLoadingScreen extends StatelessWidget {
  const AuthLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.account_balance_wallet_rounded,
              color: goldColor,
              size: 48,
            ),
            SizedBox(height: 22),
            SizedBox(
              height: 26,
              width: 26,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: goldColor,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Please wait...',
              style: TextStyle(
                color: mutedTextColor,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Firebase Initialization Error Screen
class FirebaseErrorApp extends StatelessWidget {
  final String error;

  const FirebaseErrorApp({
    super.key,
    required this.error,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: backgroundColor,
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.10),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.error_outline_rounded,
                    color: Colors.redAccent,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'Firebase Initialization Failed',
                  style: TextStyle(
                    color: primaryTextColor,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Unable to connect to Firebase. Please check your configuration.',
                  style: TextStyle(
                    color: mutedTextColor,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFF33302A),
                    ),
                  ),
                  child: SelectableText(
                    error,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
