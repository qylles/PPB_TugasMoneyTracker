import 'package:flutter/material.dart';

class HeaderDashboard extends StatelessWidget {
  final String name;
  final String subtitle;

  const HeaderDashboard({
    super.key,
    required this.name,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Halo, $name! 👋',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const CircleAvatar(
              backgroundColor: Color(0xFFE0E7FF),
              child: Icon(
                Icons.person,
                color: Color(0xFF1D4ED8),
              ),
            ),
          ],
        ),

        const SizedBox(height: 5),

        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}