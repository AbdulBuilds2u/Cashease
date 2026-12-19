// import 'package:flutter/material.dart';

// import 'dart:async';

// class SplashPage extends StatefulWidget {
//   const SplashPage({super.key});

//   @override
//   State<SplashPage> createState() => _SplashPageState();
// }

// class _SplashPageState extends State<SplashPage> {
//   Timer? _navigationTimer;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _navigationTimer = Timer(const Duration(seconds: 5), () {
//         if (!mounted) return;
//         Navigator.of(context).pushReplacementNamed('/auth');
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _navigationTimer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       backgroundColor: Color(0xFF6C14A8),
//       body: Center(
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             _WalletLogo(),
//             SizedBox(width: 8),
//             Text(
//               'CashEase',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 28,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _WalletLogo extends StatelessWidget {
//   const _WalletLogo();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 44,
//       height: 34,
//       decoration: BoxDecoration(
//         color: const Color(0xFF1FCB76),
//         borderRadius: BorderRadius.circular(5),
//         border: Border.all(color: Colors.white, width: 2),
//       ),
//       child: Center(
//         child: Container(
//           width: 10,
//           height: 10,
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             shape: BoxShape.circle,
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'dart:async';

import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with TickerProviderStateMixin {
  Timer? _navigationTimer;

  late AnimationController _fadeController;
  late AnimationController _breathingController;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  static const Color gold = Color(0xFFD6B45D);
  static const Color background = Color(0xFF101010);

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.97,
      end: 1.04,
    ).animate(
      CurvedAnimation(
        parent: _breathingController,
        curve: Curves.easeInOut,
      ),
    );

    _fadeController.forward();

    _breathingController.repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigationTimer = Timer(
        const Duration(seconds: 5),
        () {
          if (!mounted) return;

          Navigator.of(context).pushReplacementNamed('/auth');
        },
      );
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _fadeController.dispose();
    _breathingController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: Stack(
        children: [
          // Subtle Gold Background Glow
          Positioned(
            top: -150,
            left: -100,
            child: Container(
              height: 350,
              width: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    gold.withValues(alpha: 0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Main Splash Content
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _breathingController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _scaleAnimation.value,
                        child: child,
                      );
                    },
                    child: const _WalletLogo(),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'CashEase',
                    style: TextStyle(
                      color: gold,
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 9),

                  const Text(
                    'SMARTER PAYMENTS. SIMPLER LIFE.',
                    style: TextStyle(
                      color: Color(0xFF999999),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.2,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Branding
          Positioned(
            bottom: 35,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: const Text(
                'POWERED BY CASHEASE',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 10,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Premium Gold Wallet Logo
class _WalletLogo extends StatelessWidget {
  const _WalletLogo();

  @override
  Widget build(BuildContext context) {
    const Color gold = Color(0xFFD6B45D);

    return Container(
      height: 105,
      width: 105,
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1C),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: gold.withValues(alpha: 0.65),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: gold.withValues(alpha: 0.18),
            blurRadius: 35,
            spreadRadius: 2,
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.account_balance_wallet_rounded,
          color: gold,
          size: 53,
        ),
      ),
    );
  }
}
