import 'package:flutter/material.dart';

class CombinedInsightCard extends StatelessWidget {
  final String title;
  final String insight;
  final IconData icon;

  const CombinedInsightCard({
    Key? key,
    required this.title,
    required this.insight,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 48),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(insight),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
