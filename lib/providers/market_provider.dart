import 'package:flutter/material.dart';
import '../models/market_model.dart';

class MarketProvider extends ChangeNotifier {
  final List<MarketData> _allJobs = MarketData.allJobs;

  List<MarketData> get allJobs => _allJobs;

  List<MarketData> get blueOceanJobs =>
      _allJobs.where((j) => j.status == 'blue_ocean').toList()
        ..sort((a, b) => b.ratio.compareTo(a.ratio));

  List<MarketData> get redOceanJobs =>
      _allJobs.where((j) => j.status == 'red_ocean').toList();

  List<MarketData> get moderateJobs =>
      _allJobs.where((j) => j.status == 'moderate').toList();

  List<MarketData> getJobsByCategory(String category) =>
      _allJobs.where((j) => j.category == category).toList();

  MarketData? getJobById(String id) {
    try {
      return _allJobs.firstWhere((j) => j.id == id);
    } catch (_) {
      return null;
    }
  }
}