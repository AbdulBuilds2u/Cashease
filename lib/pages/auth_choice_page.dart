// import 'package:flutter/material.dart';

// class AuthChoicePage extends StatelessWidget {
//   const AuthChoicePage({super.key});

//   static const purple = Color(0xFF7600A8);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 28),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               const SizedBox(height: 18),
//               const Text(
//                 'CashEase',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Color(0xFF172033),
//                   fontSize: 24,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               const Spacer(),
//               const Text(
//                 'Welcome',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Color(0xFF172033),
//                   fontSize: 20,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const Text(
//                 'Sign up or login to continue',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(color: Colors.grey),
//               ),
//               const SizedBox(height: 24),
//               ElevatedButton(
//                 onPressed: () => Navigator.pushNamed(context, '/signup'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: purple,
//                   foregroundColor: Colors.white,
//                   minimumSize: const Size.fromHeight(44),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(22),
//                   ),
//                 ),
//                 child: const Text('Sign Up'),
//               ),
//               const SizedBox(height: 12),
//               OutlinedButton(
//                 onPressed: () => Navigator.pushNamed(context, '/login'),
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: purple,
//                   minimumSize: const Size.fromHeight(44),
//                   side: const BorderSide(color: purple),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(22),
//                   ),
//                 ),
//                 child: const Text('Login'),
//               ),
//               const Spacer(flex: 2),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class AuthChoicePage extends StatelessWidget {
  const AuthChoicePage({super.key});

  static const Color backgroundColor = Color(0xFF101010);
  static const Color cardColor = Color(0xFF1C1C1C);
  static const Color goldColor = Color(0xFFD6B45D);
  static const Color primaryText = Color(0xFFF5F5F5);
  static const Color mutedText = Color(0xFF999999);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 30,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 35),

                  // App Logo
                  const Icon(
                    Icons.account_balance_wallet_rounded,
                    color: goldColor,
                    size: 75,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'CashEase',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: primaryText,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 90),

                  const Text(
                    'Welcome',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: primaryText,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Manage your payments with ease.\nSign up or login to continue.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: mutedText,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 45),

                  // Create Account Button
                  SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/signup');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: goldColor,
                        foregroundColor: backgroundColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Login Button
                  SizedBox(
                    height: 54,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: goldColor,
                        side: const BorderSide(
                          color: goldColor,
                          width: 1.2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 75),

                  const Text(
                    'SECURE PAYMENTS. SIMPLER LIFE.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: mutedText,
                      fontSize: 10,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
