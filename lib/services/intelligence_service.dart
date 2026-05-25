import '../models/skill_model.dart';
import '../models/market_model.dart';
import '../models/insight_model.dart';
import 'decay_service.dart';
import 'arbitrage_service.dart';

class IntelligenceService {
  final DecayService _decay = DecayService();
  final ArbitrageService _arb = ArbitrageService();

  /// Generates actionable insights by combining skill decay and market data
  List<InsightModel> generateInsights(
    List<SkillModel> skills,
    List<MarketData> marketData,
  ) {
    final List<InsightModel> insights = [];

    for (final skill in skills) {
      // Calculate current decay status
      final daysSinceLastPractice = 
          DateTime.now().difference(skill.lastPracticed).inDays;
      final currentRetention = _decay.calculateRetention(
        daysSinceLastPractice, 
        skill.type,
      );
      
      // Predict retention in 7 days without practice
      final futureRetention = _decay.calculateRetention(
        daysSinceLastPractice + 7, 
        skill.type,
      );

      // Skip skills that are still healthy
      if (currentRetention >= 70 && futureRetention >= 60) continue;

      // Find related jobs for this skill
      final relatedJobs = marketData
          .where((j) => j.requiredSkills.any((s) =>
              s.toLowerCase().contains(skill.name.toLowerCase())))
          .toList();

      if (relatedJobs.isEmpty) {
        // No market data available - still warn about decay
        if (currentRetention < 50) {
          insights.add(InsightModel(
            skillName: skill.name,
            retention: currentRetention,
            skillType: skill.type,
            marketStatus: 'unknown',
            action: 'PRACTICE',
            pivotRole: null,
            pivotRatio: 0,
            message: '${skill.name} ${currentRetention.toStringAsFixed(0)}% '
                'par hai. ${_getDecayWarning(currentRetention, futureRetention)}',
            timeROI: _getTimeNeeded(currentRetention),
          ));
        }
        continue;
      }

      // Get the best job opportunity
      final primaryJob =
          relatedJobs.reduce((a, b) => a.ratio > b.ratio ? a : b);

      if (primaryJob.ratio < 1.0) {
        // PIVOT — market bad hai aur skill bhi rust ho rahi hai
        final pivotJob = _arb.getBestPivot(skill.name, marketData);
        if (pivotJob != null) {
          insights.add(InsightModel(
            skillName: skill.name,
            retention: currentRetention,
            skillType: skill.type,
            marketStatus: 'bad',
            action: 'PIVOT',
            pivotRole: pivotJob.role,
            pivotRatio: pivotJob.ratio,
            message: '⚠️ ${skill.name} ${currentRetention.toStringAsFixed(0)}% '
                'par hai aur market bhi dead hai (${primaryJob.ratio.toStringAsFixed(1)}x). '
                '${_getDecayWarning(currentRetention, futureRetention)}\n\n'
                '💡 Better option: ${pivotJob.role} — '
                '${pivotJob.ratio.toStringAsFixed(1)}x more opportunity!',
            timeROI: _calculateTimeROI(pivotJob),
          ));
        }
      } else if (currentRetention < 60 || futureRetention < 50) {
        // REVIVE — market good hai but skill rust ho rahi hai
        final daysToRevive = _calculateDaysToRevive(currentRetention, skill.type);
        
        insights.add(InsightModel(
          skillName: skill.name,
          retention: currentRetention,
          skillType: skill.type,
          marketStatus: 'good',
          action: 'REVIVE',
          pivotRole: primaryJob.role,
          pivotRatio: primaryJob.ratio,
          message: '🔥 ${skill.name} revive karna worth it hai!\n'
              '📊 Current: ${currentRetention.toStringAsFixed(0)}%\n'
              '📉 7 days mein: ${futureRetention.toStringAsFixed(0)}%\n\n'
              '💼 ${primaryJob.openings} jobs waiting (${primaryJob.ratio.toStringAsFixed(1)}x ratio)\n'
              '⏱️ ${daysToRevive} days consistent practice = 80%+ mastery',
          timeROI: _calculateTimeROI(primaryJob),
        ));
      } else if (primaryJob.ratio >= 3.0) {
        // OPPORTUNITY — skill good hai aur market bhi hot hai
        insights.add(InsightModel(
          skillName: skill.name,
          retention: currentRetention,
          skillType: skill.type,
          marketStatus: 'hot',
          action: 'CAPITALIZE',
          pivotRole: primaryJob.role,
          pivotRatio: primaryJob.ratio,
          message: '🚀 ${skill.name} + market dono peak par hain!\n'
              '📊 Your mastery: ${currentRetention.toStringAsFixed(0)}%\n'
              '💼 ${primaryJob.openings} openings (${primaryJob.ratio.toStringAsFixed(1)}x)\n\n'
              '💡 Apply karne ka best time hai!',
          timeROI: _calculateTimeROI(primaryJob),
        ));
      }
    }

    // Sort by urgency (low retention + good market first)
    insights.sort((a, b) {
      final urgencyA = _calculateUrgency(a);
      final urgencyB = _calculateUrgency(b);
      return urgencyB.compareTo(urgencyA);
    });

    return insights;
  }

  /// Calculate urgency score for sorting insights
  double _calculateUrgency(InsightModel insight) {
    double score = 0;
    
    // Lower retention = more urgent
    score += (100 - insight.retention) * 0.5;
    
    // Higher market ratio = more opportunity
    score += insight.pivotRatio * 10;
    
    // Action type priority
    if (insight.action == 'REVIVE') score += 20;
    if (insight.action == 'PIVOT') score += 15;
    if (insight.action == 'CAPITALIZE') score += 30;
    
    return score;
  }

  /// Predict how many days of practice needed to reach 80% retention
  int _calculateDaysToRevive(double currentRetention, String skillType) {
    int days = 0;
    double retention = currentRetention;
    
    while (retention < 80 && days < 30) {
      // Simulate daily practice (70% quiz score average)
      retention = _decay.updateAfterPractice(retention, 70);
      days++;
    }
    
    return days;
  }

  /// Generate personalized decay warning
  String _getDecayWarning(double current, double future) {
    final drop = current - future;
    
    if (drop >= 20) {
      return '⚠️ URGENT: 7 days mein ${drop.toStringAsFixed(0)}% aur girega!';
    } else if (drop >= 10) {
      return '⚠️ Warning: 7 days mein ${drop.toStringAsFixed(0)}% girega';
    } else {
      return 'Practice soon to maintain level';
    }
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

  /// Generate smart weekly practice plan based on decay rates
  Map<String, String> generateWeeklyPlan(List<SkillModel> skills) {
    final days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];
    
    // Calculate decay urgency for each skill
    final skillsWithUrgency = skills.map((skill) {
      final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
      final currentRetention = _decay.calculateRetention(daysSince, skill.type);
      final futureRetention = _decay.calculateRetention(daysSince + 7, skill.type);
      final urgency = (100 - currentRetention) + (currentRetention - futureRetention);
      
      return {
        'skill': skill,
        'retention': currentRetention,
        'urgency': urgency,
      };
    }).toList();

    // Sort by urgency (most urgent first)
    skillsWithUrgency.sort((a, b) => 
      (b['urgency'] as double).compareTo(a['urgency'] as double));

    if (skillsWithUrgency.isEmpty) {
      return Map.fromEntries(
        days.map((day) => MapEntry(day, 'No skills added yet')),
      );
    }

    // Distribute skills across week
    return Map.fromEntries(
      days.asMap().entries.map((e) {
        final index = e.key % skillsWithUrgency.length;
        final skillData = skillsWithUrgency[index];
        final skill = skillData['skill'] as SkillModel;
        final retention = skillData['retention'] as double;
        
        return MapEntry(
          e.value,
          '${skill.name} (${retention.toStringAsFixed(0)}%) — ${_getTimeNeeded(retention)}',
        );
      }),
    );
  }

  /// Get recommended practice time based on retention
  String _getTimeNeeded(double retention) {
    if (retention < 20) return '45 min practice';
    if (retention < 40) return '30 min practice';
    if (retention < 60) return '20 min practice';
    return '15 min review';
  }

  /// Get skill health status
  String getSkillHealth(SkillModel skill) {
    final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
    final retention = _decay.calculateRetention(daysSince, skill.type);
    
    if (retention >= 80) return 'Excellent 🔥';
    if (retention >= 60) return 'Good ✅';
    if (retention >= 40) return 'Needs Practice ⚠️';
    if (retention >= 20) return 'Critical 🚨';
    return 'Almost Forgotten 💀';
  }

  /// Predict when skill will drop below threshold
  int getDaysUntilCritical(SkillModel skill, {double threshold = 40}) {
    final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
    int futureDays = 0;
    
    while (futureDays < 365) {
      final retention = _decay.calculateRetention(
        daysSince + futureDays, 
        skill.type,
      );
      
      if (retention < threshold) {
        return futureDays;
      }
      futureDays++;
    }
    
    return 365; // More than a year
  }
}