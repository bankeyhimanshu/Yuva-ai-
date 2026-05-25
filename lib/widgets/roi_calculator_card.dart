import 'package:flutter/material.dart';

class ROICalculatorCard extends StatelessWidget {
  final double investment;
  final double returns;
  final String skillName;

  const ROICalculatorCard({
    Key? key,
    required this.investment,
    required this.returns,
    required this.skillName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final roi = investment > 0 ? ((returns - investment) / investment) * 100 : 0;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(skillName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Investment: \$$investment'),
                Text('Returns: \$$returns'),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'ROI: ${roi.toStringAsFixed(2)}%',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: roi >= 0 ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
