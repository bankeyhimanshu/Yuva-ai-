import '../models/market_model.dart';

class ArbitrageService {
  List<MarketData> getMatchedOpportunities(List<String> userSkills) {
    final opportunities = MarketData.allJobs
        .where((job) => job.status != 'red_ocean')
        .toList()
      ..sort((a, b) => b.ratio.compareTo(a.ratio));

    return opportunities;
  }

  int calculateMatchPercent(MarketData job, List<String> userSkills) {
    if (job.requiredSkills.isEmpty) return 0;
    
    final normalizedUserSkills = userSkills
        .map((s) => s.toLowerCase().trim())
        .toList();
    
    final matching = job.requiredSkills.where((s) {
      final skillLower = s.toLowerCase().trim();
      return normalizedUserSkills.any((us) => 
        us.contains(skillLower) || skillLower.contains(us)
      );
    }).length;
    
    return (matching / job.requiredSkills.length * 100).round();
  }

  MarketData? getBestPivot(String skillName, List<MarketData> allJobs) {
    final candidates = allJobs.where((j) =>
        j.status == 'blue_ocean' &&
        j.requiredSkills.any((s) =>
            s.toLowerCase().contains(skillName.toLowerCase()))).toList();

    if (candidates.isEmpty) return null;

    return candidates.reduce((best, job) =>
        job.ratio > best.ratio ? job : best);
  }
}