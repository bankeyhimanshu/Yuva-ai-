class UserModel {
  final String id;
  final String name;
  final String email;
  final String password;
  final String college;
  final String branch;
  final String year;
  final bool aptitudeCompleted;
  final bool isPremium;
  final Map<String, dynamic> aptitudeScores;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.college,
    required this.branch,
    required this.year,
    required this.aptitudeCompleted,
    required this.isPremium,
    required this.aptitudeScores,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'password': password,
        'college': college,
        'branch': branch,
        'year': year,
        'aptitudeCompleted': aptitudeCompleted,
        'isPremium': isPremium,
        'aptitudeScores': aptitudeScores,
        'createdAt': createdAt.toIso8601String(),
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        name: json['name'] as String,
        email: json['email'] as String,
        password: json['password'] as String,
        college: json['college'] as String,
        branch: json['branch'] as String,
        year: json['year'] as String,
        aptitudeCompleted: json['aptitudeCompleted'] as bool,
        isPremium: json['isPremium'] as bool,
        aptitudeScores: Map<String, dynamic>.from(json['aptitudeScores'] as Map),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? password,
    String? college,
    String? branch,
    String? year,
    bool? aptitudeCompleted,
    bool? isPremium,
    Map<String, dynamic>? aptitudeScores,
    DateTime? createdAt,
  }) =>
      UserModel(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        password: password ?? this.password,
        college: college ?? this.college,
        branch: branch ?? this.branch,
        year: year ?? this.year,
        aptitudeCompleted: aptitudeCompleted ?? this.aptitudeCompleted,
        isPremium: isPremium ?? this.isPremium,
        aptitudeScores: aptitudeScores ?? this.aptitudeScores,
        createdAt: createdAt ?? this.createdAt,
      );
}