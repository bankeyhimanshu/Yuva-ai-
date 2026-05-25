import '../models/skill_model.dart';
import '../models/market_model.dart';
import '../models/insight_model.dart';
import 'decay_service.dart';
import 'arbitrage_service.dart';

class IntelligenceService {
  final DecayService _decay = DecayService();
  final ArbitrageService _arb = ArbitrageService();

  List<InsightModel> generateInsights(
    List<SkillModel> skills,
    List<MarketData> marketData,
  ) {
    final List<InsightModel> insights = [];

    for (final skill in skills) {
      if (skill.currentRetention >= 50) continue;

      final relatedJobs = marketData
          .where((j) => j.requiredSkills.any((s) =>
              s.toLowerCase().contains(skill.name.toLowerCase())))
          .toList();

      if (relatedJobs.isEmpty) continue;

      final primaryJob =
          relatedJobs.reduce((a, b) => a.ratio > b.ratio ? a : b);

      if (primaryJob.ratio < 1.0) {
        // PIVOT — market bad hai
        final pivotJob = _arb.getBestPivot(skill.name, marketData);
        if (pivotJob != null) {
          insights.add(InsightModel(
            skillName: skill.name,
            retention: skill.currentRetention,
            skillType: skill.type,
            marketStatus: 'bad',
            action: 'PIVOT',
            pivotRole: pivotJob.role,
            pivotRatio: pivotJob.ratio,
            message: '${skill.name} rust bhi ho rahi hai '
                'aur market bhi dead hai. '
                '${pivotJob.role} try karo — '
                '${pivotJob.ratio.toStringAsFixed(1)}x more opportunity.',
            timeROI: _calculateTimeROI(pivotJob),
          ));
        }
      } else {
        // REVIVE — market good hai
        insights.add(InsightModel(
          skillName: skill.name,
          retention: skill.currentRetention,
          skillType: skill.type,
          marketStatus: 'good',
          action: 'REVIVE',
          pivotRole: primaryJob.role,
          pivotRatio: primaryJob.ratio,
          message: '${skill.name} revive karna worth it hai! '
              '${primaryJob.openings} jobs waiting hain. '
              'Aaj 20 min practice karo.',
          timeROI: _calculateTimeROI(primaryJob),
        ));
      }
    }
    return insights;
  }

  String _calculateTimeROI(MarketData job) {
    if (job.ratio >= 5) {
      return '${job.timeToLearn} → 60%+ job probability 🔥';
    }
    if (job.ratio >= 3) {
      return '${job.timeToLearn} → 40-60% job probability ✅';
    }
    if (job.ratio >= 1) {
      return '${job.timeToLearn} → 20-40% job probability ⚠️';
    }
    return 'Time lagana worth it nahi ❌';
  }

  Map<String, String> generateWeeklyPlan(List<SkillModel> skills) {
    final days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];
    final sorted = [...skills]
      ..sort((a, b) => a.currentRetention.compareTo(b.currentRetention));

    if (sorted.isEmpty) {
      return Map.fromEntries(
        days.map((day) => MapEntry(day, 'No skills added yet')),
      );
    }

    return Map.fromEntries(
      days.asMap().entries.map((e) {
        final skill = sorted[e.key % sorted.length];
        return MapEntry(
          e.value,
          '${skill.name} — ${_getTimeNeeded(skill.currentRetention)}',
        );
      }),
    );
  }

  String _getTimeNeeded(double retention) {
    if (retention < 20) return '45 min practice';
    if (retention < 40) return '30 min practice';
    if (retention < 60) return '20 min practice';
    return '15 min review';
  }
}