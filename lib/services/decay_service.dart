import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DecayService {
  static const Map<String, double> _multipliers = {
    'programming_language': 1.0,
    'framework': 1.3,
    'concept': 1.5,
    'soft_skill': 0.6,
  };

  double calculateRetention(int daysSinceLastPractice, String skillType) {
    final double m = _multipliers[skillType] ?? 1.0;
    final double S = 1.84 * (1 / m);
    final double retention = 100 * exp(-daysSinceLastPractice / (S * 10));
    return retention.clamp(0.0, 100.0);
  }

  double updateAfterPractice(double currentRetention, int quizScore) {
    const Map<int, double> boosts = {
      1: 10,
      2: 20,
      3: 35,
      4: 50,
      5: 70,
    };
    return (currentRetention + (boosts[quizScore] ?? 0)).clamp(0.0, 100.0);
  }

  String getStatus(double retention) {
    if (retention >= 90) return 'Expert 🟢';
    if (retention >= 70) return 'Fresh ✅';
    if (retention >= 50) return 'Moderate 🟡';
    if (retention >= 30) return 'Decaying ⚠️';
    if (retention >= 10) return 'Critical 🔴';
    return 'Forgotten 💀';
  }

  Color getColor(double retention) {
    if (retention >= 70) return const Color(0xFF4ADE80);
    if (retention >= 50) return const Color(0xFF22D3EE);
    if (retention >= 30) return const Color(0xFFFBBF24);
    return const Color(0xFFF87171);
  }

  List<FlSpot> getDecayCurve(String skillType) {
    return List.generate(19, (i) {
      final days = i * 5;
      return FlSpot(
        days.toDouble(),
        calculateRetention(days, skillType),
      );
    });
  }

  List<FlSpot> getIdealCurve() {
    return List.generate(13, (i) {
      final days = i * 7;
      return FlSpot(
        days.toDouble(),
        95.0 - (i * 2.0),
      );
    });
  }
}