// import 'package:flutter/material.dart';

// class TransferPage extends StatefulWidget {
//   const TransferPage({super.key});

//   @override
//   State<TransferPage> createState() => _TransferPageState();
// }

// class _TransferPageState extends State<TransferPage> {
//   static const purple = Color(0xFF7600A8);
//   final TextEditingController _searchController = TextEditingController();

//   final List<_ContactData> _contacts = const [
//     _ContactData('W', 'Wahyu', '0877 1234 5678', Color(0xFFFFB74D)),
//     _ContactData('I', 'Iwan', '0812 9876 5432', Color(0xFF64B5F6)),
//     _ContactData('P', 'Putri', '0813 4556 7789', Color(0xFFEF5350)),
//     _ContactData('R', 'Rani', '0821 3344 5566', Color(0xFFAB47BC)),
//     _ContactData('M', 'Made', '0857 2211 8899', Color(0xFF26A69A)),
//   ];

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   void _openFriend(String name) {
//     Navigator.pushNamed(context, '/transfer-friend', arguments: name);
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
//           'Transfer',
//           style: TextStyle(
//             color: purple,
//             fontSize: 17,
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
//         padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 14),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF2F2F5),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: TextField(
//               controller: _searchController,
//               onChanged: (_) => setState(() {}),
//               decoration: const InputDecoration(
//                 icon: Icon(Icons.search, size: 20, color: Colors.grey),
//                 hintText: 'Search',
//                 hintStyle: TextStyle(fontSize: 13),
//                 border: InputBorder.none,
//               ),
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'Recent',
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
//           ),
//           const SizedBox(height: 12),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _RecipientAvatar(
//                 initial: 'A',
//                 name: 'Adit',
//                 onTap: () => _openFriend('Adit'),
//               ),
//               _RecipientAvatar(
//                 initial: 'B',
//                 name: 'Budi',
//                 onTap: () => _openFriend('Budi'),
//               ),
//               _RecipientAvatar(
//                 initial: 'C',
//                 name: 'Citra',
//                 onTap: () => _openFriend('Citra'),
//               ),
//               _RecipientAvatar(
//                 initial: 'D',
//                 name: 'Dani',
//                 onTap: () => _openFriend('Dani'),
//               ),
//               _RecipientAvatar(
//                 initial: 'S',
//                 name: 'Sari',
//                 onTap: () => _openFriend('Sari'),
//               ),
//             ],
//           ),
//           const SizedBox(height: 18),
//           const Text(
//             'Contacts',
//             style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
//           ),
//           const SizedBox(height: 8),
//           ..._contacts
//               .where(
//                 (contact) => contact.name.toLowerCase().contains(
//                   _searchController.text.toLowerCase(),
//                 ),
//               )
//               .map(
//                 (contact) => _ContactItem(
//                   initial: contact.initial,
//                   name: contact.name,
//                   account: contact.account,
//                   color: contact.color,
//                   onTap: () => _openFriend(contact.name),
//                 ),
//               ),
//         ],
//       ),
//     );
//   }
// }

// class _RecipientAvatar extends StatelessWidget {
//   const _RecipientAvatar({
//     required this.initial,
//     required this.name,
//     required this.onTap,
//   });

//   final String initial;
//   final String name;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 22,
//             backgroundColor: const Color(0xFFB4C0D8),
//             child: Text(
//               initial,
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

// class _ContactItem extends StatelessWidget {
//   const _ContactItem({
//     required this.initial,
//     required this.name,
//     required this.account,
//     required this.color,
//     required this.onTap,
//   });

//   final String initial;
//   final String name;
//   final String account;
//   final Color color;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 8),
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(color: const Color(0xFFF0F0F3)),
//         ),
//         child: Row(
//           children: [
//             CircleAvatar(
//               radius: 18,
//               backgroundColor: color,
//               child: Text(
//                 initial,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     name,
//                     style: const TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Text(
//                     account,
//                     style: const TextStyle(color: Colors.grey, fontSize: 10),
//                   ),
//                 ],
//               ),
//             ),
//             const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _ContactData {
//   const _ContactData(this.initial, this.name, this.account, this.color);

//   final String initial;
//   final String name;
//   final String account;
//   final Color color;
// }



import 'package:flutter/material.dart';

class TransferPage extends StatefulWidget {
  const TransferPage({super.key});

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  static const Color gold = Color(0xFFD6B45D);
  static const Color background = Color(0xFF101010);
  static const Color card = Color(0xFF1C1C1C);
  static const Color primaryText = Color(0xFFF5F5F5);
  static const Color mutedText = Color(0xFF999999);
  static const Color border = Color(0xFF33302A);

  final TextEditingController _searchController =
      TextEditingController();

  final List<_ContactData> _contacts = const [
    _ContactData('W', 'Wahyu', '0877 1234 5678', Color(0xFFFFB74D)),
    _ContactData('I', 'Iwan', '0812 9876 5432', Color(0xFF64B5F6)),
    _ContactData('P', 'Putri', '0813 4556 7789', Color(0xFFEF5350)),
    _ContactData('R', 'Rani', '0821 3344 5566', Color(0xFFAB47BC)),
    _ContactData('M', 'Made', '0857 2211 8899', Color(0xFF26A69A)),
  ];

  final List<_ContactData> _recentContacts = const [
    _ContactData('A', 'Adit', '', Color(0xFFD6B45D)),
    _ContactData('B', 'Budi', '', Color(0xFF64B5F6)),
    _ContactData('C', 'Citra', '', Color(0xFFEF5350)),
    _ContactData('D', 'Dani', '', Color(0xFFAB47BC)),
    _ContactData('S', 'Sari', '', Color(0xFF26A69A)),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFriend(String name) {
    Navigator.pushNamed(
      context,
      '/transfer-friend',
      arguments: name,
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();

    final filteredContacts = _contacts.where((contact) {
      return contact.name.toLowerCase().contains(query) ||
          contact.account.toLowerCase().contains(query);
    }).toList();

    final filteredRecent = _recentContacts.where((contact) {
      return contact.name.toLowerCase().contains(query);
    }).toList();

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
          'Transfer Money',
          style: TextStyle(
            color: primaryText,
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('More options coming soon'),
                ),
              );
            },
            icon: const Icon(
              Icons.more_vert_rounded,
              color: primaryText,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                // Header Information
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
                  'Choose a recipient to send money instantly.',
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 24),

                // Search Bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: border),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(
                      color: primaryText,
                      fontSize: 14,
                    ),
                    cursorColor: gold,
                    decoration: InputDecoration(
                      icon: const Icon(
                        Icons.search_rounded,
                        color: gold,
                        size: 22,
                      ),
                      hintText: 'Search name or account number',
                      hintStyle: const TextStyle(
                        color: mutedText,
                        fontSize: 12,
                      ),
                      border: InputBorder.none,
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                              icon: const Icon(
                                Icons.close_rounded,
                                color: mutedText,
                                size: 19,
                              ),
                            )
                          : null,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Recent Contacts
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Recent Contacts',
                        style: TextStyle(
                          color: primaryText,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      '${filteredRecent.length} Contacts',
                      style: const TextStyle(
                        color: mutedText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                if (filteredRecent.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      'No recent contacts found.',
                      style: TextStyle(color: mutedText),
                    ),
                  )
                else
                  SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: filteredRecent.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: 20),
                      itemBuilder: (context, index) {
                        final contact = filteredRecent[index];

                        return _RecipientAvatar(
                          initial: contact.initial,
                          name: contact.name,
                          color: contact.color,
                          onTap: () => _openFriend(contact.name),
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 25),

                // Contacts Heading
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'All Contacts',
                        style: TextStyle(
                          color: primaryText,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      '${filteredContacts.length} Contacts',
                      style: const TextStyle(
                        color: mutedText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Contact List
                if (filteredContacts.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.person_search_rounded,
                          color: mutedText,
                          size: 38,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No contacts found',
                          style: TextStyle(
                            color: primaryText,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Try searching with another name.',
                          style: TextStyle(
                            color: mutedText,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ...filteredContacts.map(
                    (contact) => _ContactItem(
                      initial: contact.initial,
                      name: contact.name,
                      account: contact.account,
                      color: contact.color,
                      onTap: () => _openFriend(contact.name),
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

// Recent Contact Avatar
class _RecipientAvatar extends StatelessWidget {
  const _RecipientAvatar({
    required this.initial,
    required this.name,
    required this.color,
    required this.onTap,
  });

  final String initial;
  final String name;
  final Color color;
  final VoidCallback onTap;

  static const Color gold = Color(0xFFD6B45D);
  static const Color card = Color(0xFF1C1C1C);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: SizedBox(
        width: 60,
        child: Column(
          children: [
            Container(
              height: 53,
              width: 53,
              decoration: BoxDecoration(
                color: card,
                shape: BoxShape.circle,
                border: Border.all(
                  color: gold.withValues(alpha: 0.35),
                  width: 1.2,
                ),
              ),
              child: Center(
                child: Text(
                  initial,
                  style: TextStyle(
                    color: color,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 9),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFF5F5F5),
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Contact List Item
class _ContactItem extends StatelessWidget {
  const _ContactItem({
    required this.initial,
    required this.name,
    required this.account,
    required this.color,
    required this.onTap,
  });

  final String initial;
  final String name;
  final String account;
  final Color color;
  final VoidCallback onTap;

  static const Color gold = Color(0xFFD6B45D);
  static const Color card = Color(0xFF1C1C1C);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: const EdgeInsets.only(bottom: 11),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: card,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: const Color(0xFF33302A),
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  initial,
                  style: TextStyle(
                    color: color,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: Color(0xFFF5F5F5),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    account,
                    style: const TextStyle(
                      color: Color(0xFF999999),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: gold.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.arrow_forward_rounded,
                color: gold,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Contact Data Model
class _ContactData {
  const _ContactData(
    this.initial,
    this.name,
    this.account,
    this.color,
  );

  final String initial;
  final String name;
  final String account;
  final Color color;
}
