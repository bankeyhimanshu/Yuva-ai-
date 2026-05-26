import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../theme/app_theme.dart';
import '../../providers/user_provider.dart';
import '../../providers/skill_provider.dart';
import '../../models/skill_model.dart';
import '../main_screen.dart';

class AptitudeTestScreen extends StatefulWidget {
  const AptitudeTestScreen({Key? key}) : super(key: key);

  @override
  State<AptitudeTestScreen> createState() => _AptitudeTestScreenState();
}

class _AptitudeTestScreenState extends State<AptitudeTestScreen> {
  int _currentStep = 0;
  final Map<String, double> _skillProficiency = {};
  final List<String> _selectedSkills = [];

  final List<Map<String, dynamic>> _skillCategories = [
    {
      'category': 'Programming Languages',
      'type': 'programming_language',
      'skills': ['Python', 'JavaScript', 'Java', 'C++', 'Go', 'Rust', 'PHP', 'Ruby']
    },
    {
      'category': 'Web Frameworks',
      'type': 'framework',
      'skills': ['React', 'Angular', 'Vue.js', 'Django', 'Flask', 'Express.js', 'Next.js']
    },
    {
      'category': 'Mobile & Desktop',
      'type': 'framework',
      'skills': ['Flutter', 'React Native', 'Swift', 'Kotlin', 'Electron']
    },
    {
      'category': 'Backend & DevOps',
      'type': 'concept',
      'skills': ['Docker', 'Kubernetes', 'AWS', 'Linux', 'Git', 'CI/CD', 'MongoDB', 'PostgreSQL']
    },
    {
      'category': 'Data & ML',
      'type': 'concept',
      'skills': ['Machine Learning', 'Data Analysis', 'TensorFlow', 'Pandas', 'SQL']
    },
    {
      'category': 'Soft Skills',
      'type': 'soft_skill',
      'skills': ['Technical Writing', 'Communication', 'Problem Solving', 'Team Work']
    },
  ];

  void _completeAptitude() async {
    if (_selectedSkills.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one skill'),
          backgroundColor: AppTheme.danger,
        ),
      );
      return;
    }

    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final skillProvider = Provider.of<SkillProvider>(context, listen: false);

    // Mark aptitude as done
    await userProvider.markAptitudeDone(_skillProficiency);

    // Add skills to skill provider
    for (String skillName in _selectedSkills) {
      final skillType = _getSkillType(skillName);
      final proficiency = _skillProficiency[skillName] ?? 70.0;

      final skill = SkillModel(
        id: DateTime.now().millisecondsSinceEpoch.toString() + skillName,
        name: skillName,
        type: skillType,
        initialProficiency: proficiency,
        currentRetention: proficiency,
        lastPracticed: DateTime.now(),
        streakDays: 0,
        practiceHistory: [],
      );

      await skillProvider.addSkill(skill);
    }

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainScreen()),
    );
  }

  String _getSkillType(String skillName) {
    for (var category in _skillCategories) {
      if ((category['skills'] as List).contains(skillName)) {
        return category['type'] as String;
      }
    }
    return 'concept';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Skill Assessment'),
        backgroundColor: AppTheme.surfaceColor,
      ),
      body: Column(
        children: [
          // Progress indicator
          FadeInDown(
            child: Container(
              padding: const EdgeInsets.all(16),
              color: AppTheme.surfaceColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Step ${_currentStep + 1} of ${_skillCategories.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${_selectedSkills.length} skills selected',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (_currentStep + 1) / _skillCategories.length,
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
                  ),
                ],
              ),
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: FadeIn(
                key: ValueKey(_currentStep),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _skillCategories[_currentStep]['category'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select skills you know and rate your proficiency',
                      style: TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Skill chips
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: (_skillCategories[_currentStep]['skills'] as List<String>)
                          .map((skill) {
                        final isSelected = _selectedSkills.contains(skill);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                _selectedSkills.remove(skill);
                                _skillProficiency.remove(skill);
                              } else {
                                _selectedSkills.add(skill);
                                _skillProficiency[skill] = 70.0;
                              }
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primary.withValues(alpha: 0.2)
                                  : Colors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? AppTheme.primary
                                    : Colors.white.withValues(alpha: 0.1),
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isSelected)
                                  const Icon(
                                    Icons.check_circle,
                                    color: AppTheme.primary,
                                    size: 18,
                                  ),
                                if (isSelected) const SizedBox(width: 6),
                                Text(
                                  skill,
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : Colors.white70,
                                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),

                    // Proficiency sliders for selected skills
                    if (_selectedSkills
                        .where((s) =>
                            (_skillCategories[_currentStep]['skills'] as List).contains(s))
                        .isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Rate your proficiency:',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ..._selectedSkills
                              .where((s) =>
                                  (_skillCategories[_currentStep]['skills'] as List)
                                      .contains(s))
                              .map((skill) {
                            final proficiency = _skillProficiency[skill] ?? 70.0;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        skill,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        '${proficiency.toInt()}%',
                                        style: const TextStyle(
                                          color: AppTheme.primary,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  SliderTheme(
                                    data: SliderThemeData(
                                      trackHeight: 6,
                                      thumbShape: const RoundSliderThumbShape(
                                        enabledThumbRadius: 8,
                                      ),
                                      overlayShape: const RoundSliderOverlayShape(
                                        overlayRadius: 16,
                                      ),
                                    ),
                                    child: Slider(
                                      value: proficiency,
                                      min: 0,
                                      max: 100,
                                      divisions: 20,
                                      activeColor: AppTheme.primary,
                                      inactiveColor: Colors.white.withValues(alpha: 0.1),
                                      onChanged: (val) {
                                        setState(() {
                                          _skillProficiency[skill] = val;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Navigation buttons
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() => _currentStep--);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        '← Previous',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ),
                if (_currentStep > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    onTap: () {
                      if (_currentStep < _skillCategories.length - 1) {
                        setState(() => _currentStep++);
                      } else {
                        _completeAptitude();
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: AppTheme.primaryGradient,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _currentStep < _skillCategories.length - 1
                            ? 'Next →'
                            : 'Complete Assessment 🚀',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}