// import 'package:flutter/material.dart';

// class OtherMenuPage extends StatelessWidget {
//   const OtherMenuPage({super.key});

//   static const purple = Color(0xFF7600A8);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7FA),
//       body: SafeArea(
//         child: Center(
//           child: Container(
//             width: 230,
//             padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF7F9FF),
//               borderRadius: BorderRadius.circular(5),
//               border: Border.all(color: const Color(0xFF1E7EEC), width: 3),
//               boxShadow: const [
//                 BoxShadow(
//                   color: Color(0x22000000),
//                   blurRadius: 12,
//                   offset: Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 const Text(
//                   'Payment List',
//                   style: TextStyle(
//                     color: purple,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 const Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     _MenuItem(icon: Icons.phone_android, label: 'Pulsa'),
//                     _MenuItem(icon: Icons.sync_alt, label: 'Top up'),
//                     _MenuItem(icon: Icons.account_tree, label: 'Electricity'),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 const Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     _MenuItem(icon: Icons.receipt_long, label: 'Invoice'),
//                     _MenuItem(icon: Icons.tv, label: 'TV Cable'),
//                     _MenuItem(icon: Icons.sports_esports, label: 'Games'),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 const Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     _MenuItem(icon: Icons.flight, label: 'Flight'),
//                     _MenuItem(icon: Icons.train, label: 'Train'),
//                     _MenuItem(icon: Icons.health_and_safety, label: 'BPJS'),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _MenuItem extends StatelessWidget {
//   const _MenuItem({required this.icon, required this.label});

//   final IconData icon;
//   final String label;

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 58,
//       child: Column(
//         children: [
//           Container(
//             width: 38,
//             height: 38,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Icon(icon, size: 20, color: OtherMenuPage.purple),
//           ),
//           const SizedBox(height: 5),
//           Text(
//             label,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               color: Color(0xFF4A4A55),
//               fontSize: 9,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class OtherMenuPage extends StatelessWidget {
  const OtherMenuPage({super.key});

  static const Color backgroundColor = Color(0xFF101010);
  static const Color cardColor = Color(0xFF1C1C1C);
  static const Color goldColor = Color(0xFFD6B45D);
  static const Color primaryText = Color(0xFFF5F5F5);
  static const Color mutedText = Color(0xFF999999);
  static const Color borderColor = Color(0xFF33302A);

  static const List<_PaymentOption> paymentOptions = [
    _PaymentOption(
      icon: Icons.phone_android_rounded,
      label: 'Pulsa',
      description: 'Mobile credit',
    ),
    _PaymentOption(
      icon: Icons.sync_alt_rounded,
      label: 'Top Up',
      description: 'Add balance',
    ),
    _PaymentOption(
      icon: Icons.electrical_services_rounded,
      label: 'Electricity',
      description: 'Electric bills',
    ),
    _PaymentOption(
      icon: Icons.receipt_long_rounded,
      label: 'Invoice',
      description: 'Pay invoices',
    ),
    _PaymentOption(
      icon: Icons.tv_rounded,
      label: 'TV Cable',
      description: 'TV subscription',
    ),
    _PaymentOption(
      icon: Icons.sports_esports_rounded,
      label: 'Games',
      description: 'Game credits',
    ),
    _PaymentOption(
      icon: Icons.flight_rounded,
      label: 'Flight',
      description: 'Flight tickets',
    ),
    _PaymentOption(
      icon: Icons.train_rounded,
      label: 'Train',
      description: 'Train tickets',
    ),
    _PaymentOption(
      icon: Icons.health_and_safety_rounded,
      label: 'BPJS',
      description: 'Health payments',
    ),
  ];

  void _onPaymentTap(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label service is coming soon.'),
        backgroundColor: cardColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.grid_view_rounded,
                        color: goldColor,
                        size: 23,
                      ),
                      SizedBox(width: 11),
                      Text(
                        'Payment Services',
                        style: TextStyle(
                          color: primaryText,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Choose a service to continue your payment.',
                    style: TextStyle(
                      color: mutedText,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Payment List',
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          'Explore available payment categories.',
                          style: TextStyle(
                            color: mutedText,
                            fontSize: 12,
                          ),
                        ),

                        const SizedBox(height: 22),

                        LayoutBuilder(
                          builder: (context, constraints) {
                            final itemWidth =
                                (constraints.maxWidth - 24) / 3;

                            return Wrap(
                              spacing: 12,
                              runSpacing: 20,
                              children: paymentOptions.map((option) {
                                return SizedBox(
                                  width: itemWidth,
                                  child: _MenuItem(
                                    icon: option.icon,
                                    label: option.label,
                                    description: option.description,
                                    onTap: () => _onPaymentTap(
                                      context,
                                      option.label,
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFF211E16),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: goldColor.withOpacity(0.2),
                      ),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: goldColor,
                          size: 20,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Payment services will become available as they are integrated into CashEase.',
                            style: TextStyle(
                              color: mutedText,
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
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

class _PaymentOption {
  final IconData icon;
  final String label;
  final String description;

  const _PaymentOption({
    required this.icon,
    required this.label,
    required this.description,
  });
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.description,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String description;
  final VoidCallback onTap;

  static const Color goldColor = Color(0xFFD6B45D);
  static const Color primaryText = Color(0xFFF5F5F5);
  static const Color mutedText = Color(0xFF999999);
  static const Color borderColor = Color(0xFF33302A);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 5,
            vertical: 13,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF242424),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            children: [
              Container(
                height: 47,
                width: 47,
                decoration: BoxDecoration(
                  color: goldColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  icon,
                  color: goldColor,
                  size: 23,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: primaryText,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: mutedText,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
