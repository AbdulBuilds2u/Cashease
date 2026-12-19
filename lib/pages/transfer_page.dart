import 'package:flutter/material.dart';

class TransferPage extends StatefulWidget {
  const TransferPage({super.key});

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  static const purple = Color(0xFF7600A8);
  final TextEditingController _searchController = TextEditingController();

  final List<_ContactData> _contacts = const [
    _ContactData('W', 'Wahyu', '0877 1234 5678', Color(0xFFFFB74D)),
    _ContactData('I', 'Iwan', '0812 9876 5432', Color(0xFF64B5F6)),
    _ContactData('P', 'Putri', '0813 4556 7789', Color(0xFFEF5350)),
    _ContactData('R', 'Rani', '0821 3344 5566', Color(0xFFAB47BC)),
    _ContactData('M', 'Made', '0857 2211 8899', Color(0xFF26A69A)),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFriend(String name) {
    Navigator.pushNamed(context, '/transfer-friend', arguments: name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: purple),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Transfer',
          style: TextStyle(
            color: purple,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 14),
            child: Icon(Icons.more_vert, color: purple),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                icon: Icon(Icons.search, size: 20, color: Colors.grey),
                hintText: 'Search',
                hintStyle: TextStyle(fontSize: 13),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Recent',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _RecipientAvatar(
                initial: 'A',
                name: 'Adit',
                onTap: () => _openFriend('Adit'),
              ),
              _RecipientAvatar(
                initial: 'B',
                name: 'Budi',
                onTap: () => _openFriend('Budi'),
              ),
              _RecipientAvatar(
                initial: 'C',
                name: 'Citra',
                onTap: () => _openFriend('Citra'),
              ),
              _RecipientAvatar(
                initial: 'D',
                name: 'Dani',
                onTap: () => _openFriend('Dani'),
              ),
              _RecipientAvatar(
                initial: 'S',
                name: 'Sari',
                onTap: () => _openFriend('Sari'),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Contacts',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ..._contacts
              .where(
                (contact) => contact.name.toLowerCase().contains(
                  _searchController.text.toLowerCase(),
                ),
              )
              .map(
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
    );
  }
}

class _RecipientAvatar extends StatelessWidget {
  const _RecipientAvatar({
    required this.initial,
    required this.name,
    required this.onTap,
  });

  final String initial;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFFB4C0D8),
            child: Text(
              initial,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}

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

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFF0F0F3)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: color,
              child: Text(
                initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    account,
                    style: const TextStyle(color: Colors.grey, fontSize: 10),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

class _ContactData {
  const _ContactData(this.initial, this.name, this.account, this.color);

  final String initial;
  final String name;
  final String account;
  final Color color;
}
