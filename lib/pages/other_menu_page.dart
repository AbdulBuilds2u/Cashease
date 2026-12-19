import 'package:flutter/material.dart';

class OtherMenuPage extends StatelessWidget {
  const OtherMenuPage({super.key});

  static const purple = Color(0xFF7600A8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FA),
      body: SafeArea(
        child: Center(
          child: Container(
            width: 230,
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F9FF),
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: const Color(0xFF1E7EEC), width: 3),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x22000000),
                  blurRadius: 12,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Payment List',
                  style: TextStyle(
                    color: purple,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _MenuItem(icon: Icons.phone_android, label: 'Pulsa'),
                    _MenuItem(icon: Icons.sync_alt, label: 'Top up'),
                    _MenuItem(icon: Icons.account_tree, label: 'Electricity'),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _MenuItem(icon: Icons.receipt_long, label: 'Invoice'),
                    _MenuItem(icon: Icons.tv, label: 'TV Cable'),
                    _MenuItem(icon: Icons.sports_esports, label: 'Games'),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _MenuItem(icon: Icons.flight, label: 'Flight'),
                    _MenuItem(icon: Icons.train, label: 'Train'),
                    _MenuItem(icon: Icons.health_and_safety, label: 'BPJS'),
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

class _MenuItem extends StatelessWidget {
  const _MenuItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58,
      child: Column(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: OtherMenuPage.purple),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF4A4A55),
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
