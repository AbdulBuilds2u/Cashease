// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   static const purple = Color(0xFF7600A8);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7FA),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Row(
//                 children: [
//                   Expanded(
//                     child: Text(
//                       'CashEase',
//                       style: TextStyle(
//                         color: Color(0xFF172033),
//                         fontSize: 20,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                   ),
//                   Icon(Icons.notifications_none, color: Color(0xFF6D00A5)),
//                 ],
//               ),
//               const SizedBox(height: 18),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(18),
//                 decoration: BoxDecoration(
//                   color: purple,
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 child: const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Rp 24.281.900',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 24,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     SizedBox(height: 6),
//                     Text(
//                       'Available balance',
//                       style: TextStyle(color: Colors.white70, fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 14),
//               Row(
//                 children: [
//                   Expanded(
//                     child: _SmallAction(
//                       icon: Icons.south_west,
//                       label: 'Transfer',
//                       color: purple,
//                       onTap: () => Navigator.pushNamed(context, '/transfer'),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   const Expanded(
//                     child: _SmallAction(
//                       icon: Icons.account_balance_wallet_outlined,
//                       label: 'Top Up',
//                       color: purple,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 18),
//               const Text(
//                 'Send Money',
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF172033),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   _PersonAvatar(label: '+', name: 'Add', onTap: () {}),
//                   _PersonAvatar(
//                     label: 'A',
//                     name: 'Adit',
//                     onTap: () => Navigator.pushNamed(
//                       context,
//                       '/transfer-friend',
//                       arguments: 'Adit',
//                     ),
//                   ),
//                   _PersonAvatar(label: 'B', name: 'Budi', onTap: () {}),
//                   _PersonAvatar(label: 'C', name: 'Citra', onTap: () {}),
//                   _PersonAvatar(label: 'D', name: 'Dani', onTap: () {}),
//                   _PersonAvatar(label: 'S', name: 'Sari', onTap: () {}),
//                 ],
//               ),
//               const SizedBox(height: 18),
//               const Text(
//                 'Payment',
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF172033),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               GridView.count(
//                 crossAxisCount: 4,
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 mainAxisSpacing: 12,
//                 crossAxisSpacing: 8,
//                 childAspectRatio: 0.82,
//                 children: [
//                   _PaymentItem(icon: Icons.phone_android, label: 'Pulsa'),
//                   _PaymentItem(icon: Icons.flash_on, label: 'Top Up'),
//                   _PaymentItem(icon: Icons.water_drop, label: 'PDAM'),
//                   _PaymentItem(icon: Icons.tv, label: 'Cable TV'),
//                   _PaymentItem(icon: Icons.attach_money, label: 'Send'),
//                   _PaymentItem(icon: Icons.receipt_long, label: 'Invoice'),
//                   _PaymentItem(icon: Icons.gamepad, label: 'Voucher'),
//                   _PaymentItem(
//                     icon: Icons.more_horiz,
//                     label: 'More',
//                     onTap: () => showDialog(
//                       context: context,
//                       builder: (_) => const _OtherMenuDialog(),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 6),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Latest Transaction',
//                     style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w700,
//                       color: Color(0xFF172033),
//                     ),
//                   ),
//                   TextButton(
//                     onPressed: () {},
//                     child: const Text(
//                       'See all',
//                       style: TextStyle(color: purple),
//                     ),
//                   ),
//                 ],
//               ),
//               const _TransactionItem(
//                 name: 'Toko Ijo',
//                 date: 'Today, 12:00',
//                 amount: '-Rp 400.000',
//               ),
//               const _TransactionItem(
//                 name: 'Doni',
//                 date: 'Yesterday, 14:10',
//                 amount: '+Rp 150.000',
//                 positive: true,
//               ),
//               const _TransactionItem(
//                 name: 'Internet',
//                 date: '23 Aug 2026',
//                 amount: '-Rp 350.000',
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: purple,
//         unselectedItemColor: Colors.grey,
//         currentIndex: 0,
//         onTap: (index) {
//           if (index == 1) {
//             Navigator.pushNamed(context, '/transfer');
//           }
//           if (index == 3) {
//             showModalBottomSheet<void>(
//               context: context,
//               builder: (sheetContext) => SafeArea(
//                 child: ListTile(
//                   leading: const Icon(Icons.logout),
//                   title: const Text('Logout'),
//                   onTap: () async {
//                     Navigator.pop(sheetContext);
//                     await FirebaseAuth.instance.signOut();
//                     if (!context.mounted) return;
//                     Navigator.pushNamedAndRemoveUntil(
//                       context,
//                       '/auth',
//                       (_) => false,
//                     );
//                   },
//                 ),
//               ),
//             );
//           }
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.compare_arrows),
//             label: 'Transfer',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.account_balance_wallet),
//             label: 'Wallet',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//       ),
//     );
//   }
// }

// class _SmallAction extends StatelessWidget {
//   const _SmallAction({
//     required this.icon,
//     required this.label,
//     required this.color,
//     this.onTap,
//   });

//   final IconData icon;
//   final String label;
//   final Color color;
//   final VoidCallback? onTap;

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(10),
//       child: Container(
//         height: 58,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: const Color(0xFFE7E7EC)),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircleAvatar(
//               radius: 15,
//               backgroundColor: color,
//               child: Icon(icon, size: 16, color: Colors.white),
//             ),
//             const SizedBox(width: 8),
//             Text(
//               label,
//               style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _PersonAvatar extends StatelessWidget {
//   const _PersonAvatar({required this.label, required this.name, this.onTap});

//   final String label;
//   final String name;
//   final VoidCallback? onTap;

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 21,
//             backgroundColor: label == '+'
//                 ? const Color(0xFFE9DDF3)
//                 : const Color(0xFF8EA0C6),
//             child: Text(
//               label,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//           const SizedBox(height: 5),
//           Text(name, style: const TextStyle(fontSize: 11)),
//         ],
//       ),
//     );
//   }
// }

// class _PaymentItem extends StatelessWidget {
//   const _PaymentItem({required this.icon, required this.label, this.onTap});

//   final IconData icon;
//   final String label;
//   final VoidCallback? onTap;

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(
//             width: 44,
//             height: 44,
//             decoration: BoxDecoration(
//               color: const Color(0xFFF0E4F7),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, color: HomePage.purple, size: 21),
//           ),
//           const SizedBox(height: 5),
//           Text(
//             label,
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 10),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _TransactionItem extends StatelessWidget {
//   const _TransactionItem({
//     required this.name,
//     required this.date,
//     required this.amount,
//     this.positive = false,
//   });

//   final String name;
//   final String date;
//   final String amount;
//   final bool positive;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             radius: 18,
//             backgroundColor: const Color(0xFFEDEDF2),
//             child: Text(
//               name.substring(0, 1),
//               style: const TextStyle(
//                 color: HomePage.purple,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 Text(
//                   date,
//                   style: const TextStyle(color: Colors.grey, fontSize: 10),
//                 ),
//               ],
//             ),
//           ),
//           Text(
//             amount,
//             style: TextStyle(
//               color: positive ? Colors.green : Colors.red,
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _OtherMenuDialog extends StatelessWidget {
//   const _OtherMenuDialog();

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       insetPadding: const EdgeInsets.symmetric(horizontal: 70),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
//       child: Container(
//         padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
//         decoration: BoxDecoration(
//           color: const Color(0xFFF7F9FF),
//           borderRadius: BorderRadius.circular(5),
//           border: Border.all(color: const Color(0xFF1E7EEC), width: 3),
//         ),
//         child: const Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Payment List',
//                 style: TextStyle(
//                   color: HomePage.purple,
//                   fontSize: 13,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ),
//             SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _MenuItem(icon: Icons.phone_android, label: 'Pulsa'),
//                 _MenuItem(icon: Icons.sync_alt, label: 'Top up'),
//                 _MenuItem(icon: Icons.account_tree, label: 'Electricity'),
//               ],
//             ),
//             SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _MenuItem(icon: Icons.receipt_long, label: 'Invoice'),
//                 _MenuItem(icon: Icons.tv, label: 'TV Cable'),
//                 _MenuItem(icon: Icons.sports_esports, label: 'Games'),
//               ],
//             ),
//           ],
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
//             child: Icon(icon, size: 20, color: HomePage.purple),
//           ),
//           const SizedBox(height: 5),
//           Text(
//             label,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 9),
//           ),
//         ],
//       ),
//     );
//   }
// }









import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color gold = Color(0xFFD6B45D);
  static const Color background = Color(0xFF101010);
  static const Color card = Color(0xFF1C1C1C);
  static const Color muted = Color(0xFF999999);
  static const Color border = Color(0xFF33302A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: gold,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet_rounded,
                      color: background,
                      size: 25,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CashEase',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        Text(
                          'Welcome back!',
                          style: TextStyle(
                            color: muted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _HeaderButton(
                    icon: Icons.notifications_none_rounded,
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 26),

              // BALANCE CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF302819),
                      Color(0xFF1D1B17),
                      Color(0xFF171717),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF725C31),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: gold.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'AVAILABLE BALANCE',
                          style: TextStyle(
                            color: Color(0xFFC3B99F),
                            fontSize: 11,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Icon(
                          Icons.visibility_outlined,
                          color: gold,
                          size: 20,
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    const FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Rp 24.281.900',
                        style: TextStyle(
                          color: gold,
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 9),

                    const Row(
                      children: [
                        Icon(
                          Icons.verified_user_outlined,
                          color: gold,
                          size: 14,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Your money is secure',
                          style: TextStyle(
                            color: muted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    const Divider(
                      color: border,
                      height: 1,
                    ),

                    const SizedBox(height: 16),

                    const Row(
                      children: [
                        Expanded(
                          child: _BalanceInfo(
                            title: 'Income',
                            amount: 'Rp 4.250K',
                            icon: Icons.arrow_downward_rounded,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _BalanceInfo(
                            title: 'Expenses',
                            amount: 'Rp 1.280K',
                            icon: Icons.arrow_upward_rounded,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // QUICK ACTIONS
              Row(
                children: [
                  Expanded(
                    child: _QuickAction(
                      icon: Icons.send_rounded,
                      title: 'Transfer Money',
                      primary: true,
                      onTap: () {
                        Navigator.pushNamed(context, '/transfer');
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _QuickAction(
                      icon: Icons.add_circle_outline_rounded,
                      title: 'Top Up',
                      onTap: () {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // SEND MONEY
              const _SectionHeading(
                title: 'Send Money',
                subtitle: 'Your recent contacts',
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _PersonAvatar(
                    label: '+',
                    name: 'Add',
                    onTap: () {},
                  ),
                  _PersonAvatar(
                    label: 'A',
                    name: 'Adit',
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/transfer-friend',
                        arguments: 'Adit',
                      );
                    },
                  ),
                  _PersonAvatar(
                    label: 'B',
                    name: 'Budi',
                    onTap: () {},
                  ),
                  _PersonAvatar(
                    label: 'C',
                    name: 'Citra',
                    onTap: () {},
                  ),
                  _PersonAvatar(
                    label: 'D',
                    name: 'Dani',
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // PAYMENTS
              const _SectionHeading(
                title: 'Payments',
                subtitle: 'Explore payment services',
              ),

              const SizedBox(height: 16),

              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 8,
                childAspectRatio: 0.85,
                children: [
                  _PaymentItem(
                    icon: Icons.phone_android_rounded,
                    label: 'Pulsa',
                  ),
                  _PaymentItem(
                    icon: Icons.bolt_rounded,
                    label: 'Top Up',
                  ),
                  _PaymentItem(
                    icon: Icons.water_drop_outlined,
                    label: 'PDAM',
                  ),
                  _PaymentItem(
                    icon: Icons.tv_rounded,
                    label: 'Cable TV',
                  ),
                  _PaymentItem(
                    icon: Icons.attach_money_rounded,
                    label: 'Send',
                  ),
                  _PaymentItem(
                    icon: Icons.receipt_long_rounded,
                    label: 'Invoice',
                  ),
                  _PaymentItem(
                    icon: Icons.sports_esports_rounded,
                    label: 'Voucher',
                  ),
                  _PaymentItem(
                    icon: Icons.more_horiz_rounded,
                    label: 'More',
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => const _OtherMenuDialog(),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // TRANSACTIONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _SectionHeading(
                    title: 'Latest Transactions',
                    subtitle: 'Your recent activity',
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        color: gold,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              const _TransactionItem(
                name: 'Toko Ijo',
                date: 'Today, 12:00',
                amount: '-Rp 400.000',
              ),

              const _TransactionItem(
                name: 'Doni',
                date: 'Yesterday, 14:10',
                amount: '+Rp 150.000',
                positive: true,
              ),

              const _TransactionItem(
                name: 'Internet',
                date: '23 Aug 2026',
                amount: '-Rp 350.000',
              ),
            ],
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF181818),
          border: Border(
            top: BorderSide(
              color: border,
              width: 0.7,
            ),
          ),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF181818),
          elevation: 0,
          selectedItemColor: gold,
          unselectedItemColor: muted,
          selectedFontSize: 11,
          unselectedFontSize: 10,
          currentIndex: 0,
          onTap: (index) {
            if (index == 1) {
              Navigator.pushNamed(context, '/transfer');
            }

            if (index == 3) {
              _showProfileMenu(context);
            }

            if (index == 2) {
              // Wallet screen can be connected later.
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.swap_horiz_rounded),
              label: 'Transfer',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              label: 'Wallet',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  // PROFILE MENU
  void _showProfileMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    color: muted,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 22),
                const Row(
                  children: [
                    CircleAvatar(
                      radius: 23,
                      backgroundColor: Color(0xFF39301C),
                      child: Icon(
                        Icons.person,
                        color: gold,
                      ),
                    ),
                    SizedBox(width: 12),
                    Text(
                      'Account Options',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                ListTile(
                  leading: const Icon(
                    Icons.logout_rounded,
                    color: gold,
                  ),
                  title: const Text(
                    'Logout',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () async {
                    Navigator.pop(sheetContext);

                    await FirebaseAuth.instance.signOut();

                    if (!context.mounted) return;

                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/auth',
                      (_) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// HEADER BUTTON
class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.icon,
    this.onTap,
  });

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        height: 43,
        width: 43,
        decoration: BoxDecoration(
          color: HomePage.card,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: HomePage.border),
        ),
        child: Icon(
          icon,
          color: HomePage.gold,
          size: 21,
        ),
      ),
    );
  }
}

// SECTION HEADING
class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(
            color: HomePage.muted,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

// BALANCE INFORMATION
class _BalanceInfo extends StatelessWidget {
  const _BalanceInfo({
    required this.title,
    required this.amount,
    required this.icon,
  });

  final String title;
  final String amount;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 14,
              color: HomePage.gold,
            ),
            const SizedBox(width: 5),
            Text(
              title,
              style: const TextStyle(
                color: HomePage.muted,
                fontSize: 11,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            amount,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

// QUICK ACTION
class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.title,
    this.primary = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final bool primary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 62,
        decoration: BoxDecoration(
          color: primary ? HomePage.gold : HomePage.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: primary ? HomePage.gold : HomePage.border,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: primary ? HomePage.background : HomePage.gold,
              size: 19,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: primary ? HomePage.background : Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// PERSON AVATAR
class _PersonAvatar extends StatelessWidget {
  const _PersonAvatar({
    required this.label,
    required this.name,
    this.onTap,
  });

  final String label;
  final String name;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Column(
        children: [
          Container(
            height: 47,
            width: 47,
            decoration: BoxDecoration(
              color: const Color(0xFF29251D),
              shape: BoxShape.circle,
              border: Border.all(
                color: HomePage.gold.withOpacity(0.6),
              ),
            ),
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  color: HomePage.gold,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

// PAYMENT ITEM
class _PaymentItem extends StatelessWidget {
  const _PaymentItem({
    required this.icon,
    required this.label,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Column(
        children: [
          Container(
            height: 49,
            width: 49,
            decoration: BoxDecoration(
              color: const Color(0xFF29251D),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: HomePage.border,
              ),
            ),
            child: Icon(
              icon,
              color: HomePage.gold,
              size: 23,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

// TRANSACTION ITEM
class _TransactionItem extends StatelessWidget {
  const _TransactionItem({
    required this.name,
    required this.date,
    required this.amount,
    this.positive = false,
  });

  final String name;
  final String date;
  final String amount;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: HomePage.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: HomePage.border),
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: const Color(0xFF29251D),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Center(
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : '?',
                style: const TextStyle(
                  color: HomePage.gold,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  date,
                  style: const TextStyle(
                    color: HomePage.muted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            child: Text(
              amount,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: positive ? Colors.greenAccent : HomePage.gold,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// MORE PAYMENT DIALOG
class _OtherMenuDialog extends StatelessWidget {
  const _OtherMenuDialog();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: HomePage.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: HomePage.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Payment Services',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 22),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _MenuItem(
                  icon: Icons.phone_android,
                  label: 'Pulsa',
                ),
                _MenuItem(
                  icon: Icons.sync_alt,
                  label: 'Top Up',
                ),
                _MenuItem(
                  icon: Icons.account_tree,
                  label: 'Electricity',
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _MenuItem(
                  icon: Icons.receipt_long,
                  label: 'Invoice',
                ),
                _MenuItem(
                  icon: Icons.tv,
                  label: 'TV Cable',
                ),
                _MenuItem(
                  icon: Icons.sports_esports,
                  label: 'Games',
                ),
              ],
            ),
            const SizedBox(height: 15),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Close',
                style: TextStyle(color: HomePage.gold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// MENU ITEM
class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 65,
      child: Column(
        children: [
          Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF29251D),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: HomePage.gold,
              size: 21,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
