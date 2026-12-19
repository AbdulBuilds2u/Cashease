// import 'package:flutter/material.dart';

// class TransferFriendPage extends StatefulWidget {
//   const TransferFriendPage({super.key, required this.recipient});

//   final String recipient;

//   @override
//   State<TransferFriendPage> createState() => _TransferFriendPageState();
// }

// class _TransferFriendPageState extends State<TransferFriendPage> {
//   static const purple = Color(0xFF7600A8);
//   final TextEditingController _amountController = TextEditingController();
//   final TextEditingController _noteController = TextEditingController();

//   @override
//   void dispose() {
//     _amountController.dispose();
//     _noteController.dispose();
//     super.dispose();
//   }

//   void _continue() {
//     final amount = _amountController.text.trim();
//     if (amount.isEmpty) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Enter a transfer amount')));
//       return;
//     }
//     Navigator.pushReplacementNamed(
//       context,
//       '/transfer-success',
//       arguments: {
//         'recipient': widget.recipient,
//         'amount': 'Rp $amount',
//         'note': _noteController.text.trim(),
//       },
//     );
//   }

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
//           'Transfer to Friend',
//           style: TextStyle(
//             color: purple,
//             fontSize: 16,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//         actions: const [
//           Padding(
//             padding: EdgeInsets.only(right: 14),
//             child: Icon(Icons.more_vert, color: purple),
//           ),
//         ],
//       ),
//       body: ListView(
//         padding: const EdgeInsets.fromLTRB(18, 10, 18, 20),
//         children: [
//           const Text(
//             'Recipient',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//           ),
//           const SizedBox(height: 8),
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(color: const Color(0xFFE7E7EC)),
//             ),
//             child: Row(
//               children: [
//                 CircleAvatar(
//                   radius: 20,
//                   backgroundColor: const Color(0xFF9A67C8),
//                   child: Text(
//                     widget.recipient.substring(0, 1),
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         widget.recipient,
//                         style: const TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                       const Text(
//                         'CashEase',
//                         style: TextStyle(color: Colors.grey, fontSize: 10),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'Your Balance',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             'Rp 24.281.900',
//             style: TextStyle(
//               fontSize: 22,
//               color: purple,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'Amount',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//           ),
//           const SizedBox(height: 8),
//           _FormField(
//             hint: 'Enter amount',
//             keyboardType: TextInputType.number,
//             controller: _amountController,
//           ),
//           const SizedBox(height: 12),
//           const Text(
//             'Note',
//             style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//           ),
//           const SizedBox(height: 8),
//           _FormField(hint: 'Optional note', controller: _noteController),
//           const SizedBox(height: 30),
//           SizedBox(
//             height: 44,
//             child: ElevatedButton(
//               onPressed: _continue,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: purple,
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(22),
//                 ),
//               ),
//               child: const Text(
//                 'Continue',
//                 style: TextStyle(fontWeight: FontWeight.w700),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _FormField extends StatelessWidget {
//   const _FormField({
//     required this.hint,
//     this.keyboardType,
//     required this.controller,
//   });

//   final String hint;
//   final TextInputType? keyboardType;
//   final TextEditingController controller;

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       controller: controller,
//       keyboardType: keyboardType,
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: Color(0xFFADB1BC), fontSize: 12),
//         filled: true,
//         fillColor: const Color(0xFFF2F2F5),
//         isDense: true,
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 14,
//           vertical: 14,
//         ),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TransferFriendPage extends StatefulWidget {
  const TransferFriendPage({
    super.key,
    required this.recipient,
  });

  final String recipient;

  @override
  State<TransferFriendPage> createState() =>
      _TransferFriendPageState();
}

class _TransferFriendPageState extends State<TransferFriendPage> {
  static const Color gold = Color(0xFFD6B45D);
  static const Color background = Color(0xFF101010);
  static const Color card = Color(0xFF1C1C1C);
  static const Color primaryText = Color(0xFFF5F5F5);
  static const Color mutedText = Color(0xFF999999);
  static const Color border = Color(0xFF33302A);

  final TextEditingController _amountController =
      TextEditingController();

  final TextEditingController _noteController =
      TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _continue() {
    final amount = _amountController.text.trim();

    if (amount.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a transfer amount'),
        ),
      );
      return;
    }

    Navigator.pushReplacementNamed(
      context,
      '/transfer-success',
      arguments: {
        'recipient': widget.recipient,
        'amount': 'Rp $amount',
        'note': _noteController.text.trim(),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final initial = widget.recipient.isNotEmpty
        ? widget.recipient.substring(0, 1).toUpperCase()
        : '?';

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
          'Transfer to Friend',
          style: TextStyle(
            color: primaryText,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                // Page Heading
                const Text(
                  'Send Money',
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 7),

                const Text(
                  'Enter the amount you want to send.',
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 25),

                // Recipient Section
                const Text(
                  'RECIPIENT',
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.3,
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(color: border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 53,
                        width: 53,
                        decoration: BoxDecoration(
                          color: gold.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: gold.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            initial,
                            style: const TextStyle(
                              color: gold,
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.recipient,
                              style: const TextStyle(
                                color: primaryText,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'CashEase Wallet',
                              style: TextStyle(
                                color: mutedText,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Icon(
                        Icons.verified_rounded,
                        color: gold,
                        size: 21,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Available Balance Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF29251B),
                        Color(0xFF1C1C1C),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: gold.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 43,
                        width: 43,
                        decoration: BoxDecoration(
                          color: gold.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.account_balance_wallet_rounded,
                          color: gold,
                          size: 22,
                        ),
                      ),

                      const SizedBox(width: 13),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Available Balance',
                              style: TextStyle(
                                color: mutedText,
                                fontSize: 11,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Rp 24.281.900',
                              style: TextStyle(
                                color: gold,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 27),

                // Amount Section
                const Text(
                  'Transfer Amount',
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: border),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'Rp',
                        style: TextStyle(
                          color: gold,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: TextField(
                          controller: _amountController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: false,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: const TextStyle(
                            color: primaryText,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                          cursorColor: gold,
                          decoration: const InputDecoration(
                            hintText: '0',
                            hintStyle: TextStyle(
                              color: Color(0xFF666666),
                              fontSize: 20,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 9),

                const Text(
                  'Enter the amount in Indonesian Rupiah.',
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 25),

                // Note Section
                const Text(
                  'Transfer Note',
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: border),
                  ),
                  child: TextField(
                    controller: _noteController,
                    maxLines: 3,
                    maxLength: 100,
                    style: const TextStyle(
                      color: primaryText,
                      fontSize: 13,
                    ),
                    cursorColor: gold,
                    decoration: const InputDecoration(
                      hintText: 'Add a message (optional)',
                      hintStyle: TextStyle(
                        color: mutedText,
                        fontSize: 12,
                      ),
                      contentPadding: EdgeInsets.all(16),
                      border: InputBorder.none,
                      counterStyle: TextStyle(
                        color: mutedText,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Continue Button
                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _continue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: gold,
                      foregroundColor: background,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Continue',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 9),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 19,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 17),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_outline_rounded,
                      color: mutedText,
                      size: 14,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Your transaction details are protected.',
                      style: TextStyle(
                        color: mutedText,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
