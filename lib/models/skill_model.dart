class SkillModel {
  final String id;
  final String name;
  final String type;
  final double initialProficiency;
  double currentRetention;
  DateTime lastPracticed;
  int streakDays;
  List<Map<String, dynamic>> practiceHistory;

  SkillModel({
    required this.id,
    required this.name,
    required this.type,
    required this.initialProficiency,
    required this.currentRetention,
    required this.lastPracticed,
    required this.streakDays,
    required this.practiceHistory,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'type': type,
        'initialProficiency': initialProficiency,
        'currentRetention': currentRetention,
        'lastPracticed': lastPracticed.toIso8601String(),
        'streakDays': streakDays,
        'practiceHistory': practiceHistory,
      };

  factory SkillModel.fromJson(Map<String, dynamic> json) => SkillModel(
        id: json['id'] as String,
        name: json['name'] as String,
        type: json['type'] as String,
        initialProficiency: (json['initialProficiency'] as num).toDouble(),
        currentRetention: (json['currentRetention'] as num).toDouble(),
        lastPracticed: DateTime.parse(json['lastPracticed'] as String),
        streakDays: json['streakDays'] as int,
        practiceHistory: List<Map<String, dynamic>>.from(
          (json['practiceHistory'] as List).map((e) => Map<String, dynamic>.from(e as Map)),
        ),
      );

  SkillModel copyWith({
    String? id,
    String? name,
    String? type,
    double? initialProficiency,
    double? currentRetention,
    DateTime? lastPracticed,
    int? streakDays,
    List<Map<String, dynamic>>? practiceHistory,
  }) =>
      SkillModel(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        initialProficiency: initialProficiency ?? this.initialProficiency,
        currentRetention: currentRetention ?? this.currentRetention,
        lastPracticed: lastPracticed ?? this.lastPracticed,
        streakDays: streakDays ?? this.streakDays,
        practiceHistory: practiceHistory ?? this.practiceHistory,
      );
}