// import 'package:flutter/material.dart';

// class TransferSuccessPage extends StatelessWidget {
//   const TransferSuccessPage({
//     super.key,
//     required this.recipient,
//     required this.amount,
//     required this.note,
//   });

//   final String recipient;
//   final String amount;
//   final String note;
//   static const purple = Color(0xFF7600A8);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: purple),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           'Transfer',
//           style: TextStyle(
//             color: purple,
//             fontSize: 17,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//       ),
//       body: ListView(
//         padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 22),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: const Color(0xFFE7E7EC)),
//             ),
//             child: Column(
//               children: [
//                 const CircleAvatar(
//                   radius: 27,
//                   backgroundColor: Color(0xFF35BF75),
//                   child: Icon(Icons.check, color: Colors.white, size: 34),
//                 ),
//                 const SizedBox(height: 10),
//                 const Text(
//                   'Transfer Successful',
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   amount,
//                   style: const TextStyle(
//                     color: purple,
//                     fontSize: 24,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'Transaction Details',
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
//           ),
//           const SizedBox(height: 10),
//           const _DetailRow(label: 'Transaction ID', value: 'CT-20260823-001'),
//           const _DetailRow(label: 'From', value: 'CashEase Wallet'),
//           _DetailRow(label: 'To', value: recipient),
//           _DetailRow(label: 'Amount', value: amount),
//           const _DetailRow(label: 'Fee', value: 'Rp 0'),
//           const _DetailRow(label: 'Date', value: '23 August 2026, 10:30'),
//           const SizedBox(height: 18),
//           SizedBox(
//             height: 44,
//             child: ElevatedButton(
//               onPressed: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Transfer details copied')),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: purple,
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(22),
//                 ),
//               ),
//               child: const Text(
//                 'Share',
//                 style: TextStyle(fontWeight: FontWeight.w700),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           SizedBox(
//             height: 44,
//             child: OutlinedButton(
//               onPressed: () {
//                 Navigator.pushNamedAndRemoveUntil(
//                   context,
//                   '/home',
//                   (route) => false,
//                 );
//               },
//               style: OutlinedButton.styleFrom(
//                 foregroundColor: purple,
//                 side: const BorderSide(color: purple),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(22),
//                 ),
//               ),
//               child: const Text(
//                 'Back to Home',
//                 style: TextStyle(fontWeight: FontWeight.w700),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _DetailRow extends StatelessWidget {
//   const _DetailRow({required this.label, required this.value});

//   final String label;
//   final String value;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 9),
//       decoration: const BoxDecoration(
//         border: Border(bottom: BorderSide(color: Color(0xFFF0F0F3))),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(color: Colors.grey, fontSize: 12),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               value,
//               textAlign: TextAlign.right,
//               style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class TransferSuccessPage extends StatelessWidget {
  const TransferSuccessPage({
    super.key,
    required this.recipient,
    required this.amount,
    required this.note,
  });

  final String recipient;
  final String amount;
  final String note;

  static const Color gold = Color(0xFFD6B45D);
  static const Color background = Color(0xFF101010);
  static const Color card = Color(0xFF1C1C1C);
  static const Color primaryText = Color(0xFFF5F5F5);
  static const Color mutedText = Color(0xFF999999);
  static const Color border = Color(0xFF33302A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: gold,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Transfer Receipt',
          style: TextStyle(
            color: primaryText,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                // Success Card
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: border),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 82,
                        width: 82,
                        decoration: BoxDecoration(
                          color: gold.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: gold.withValues(alpha: 0.5),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: gold.withValues(alpha: 0.12),
                              blurRadius: 25,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          color: gold,
                          size: 48,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Transfer Successful!',
                        style: TextStyle(
                          color: primaryText,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Your money transfer has been completed.',
                        style: TextStyle(
                          color: mutedText,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        'TOTAL AMOUNT',
                        style: TextStyle(
                          color: mutedText,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.5,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        amount,
                        style: const TextStyle(
                          color: gold,
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 15),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF25251F),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.verified_rounded,
                              color: gold,
                              size: 15,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Payment Completed',
                              style: TextStyle(
                                color: gold,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Transaction Details Heading
                const Text(
                  'Transaction Details',
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 13),

                // Transaction Details Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: border),
                  ),
                  child: Column(
                    children: [
                      const _DetailRow(
                        label: 'Transaction ID',
                        value: 'CT-20260823-001',
                        gold: gold,
                      ),

                      const _DetailRow(
                        label: 'From',
                        value: 'CashEase Wallet',
                        gold: gold,
                      ),

                      _DetailRow(
                        label: 'To',
                        value: recipient,
                        gold: gold,
                      ),

                      _DetailRow(
                        label: 'Amount',
                        value: amount,
                        gold: gold,
                      ),

                      const _DetailRow(
                        label: 'Transaction Fee',
                        value: 'Rp 0',
                        gold: gold,
                      ),

                      const _DetailRow(
                        label: 'Date',
                        value: '23 August 2026, 10:30',
                        gold: gold,
                      ),

                      if (note.trim().isNotEmpty)
                        _DetailRow(
                          label: 'Note',
                          value: note,
                          gold: gold,
                          showDivider: false,
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Share Button
                SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Transfer details copied',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.share_rounded,
                      size: 19,
                    ),
                    label: const Text(
                      'Share Receipt',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: gold,
                      foregroundColor: background,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Back To Home Button
                SizedBox(
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/home',
                        (route) => false,
                      );
                    },
                    icon: const Icon(
                      Icons.home_rounded,
                      size: 19,
                    ),
                    label: const Text(
                      'Back to Home',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: gold,
                      side: const BorderSide(
                        color: gold,
                        width: 1.2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Thank you for using CashEase!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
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

// Transaction Detail Row
class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    required this.gold,
    this.showDivider = true,
  });

  final String label;
  final String value;
  final Color gold;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(
                bottom: BorderSide(
                  color: Color(0xFF33302A),
                  width: 0.8,
                ),
              )
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF999999),
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Color(0xFFF5F5F5),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
