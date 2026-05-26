import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import 'onboarding_data.dart';
import '../auth/auth_screen.dart';
import '../../services/service_locator.dart';
import '../../theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLastPage = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _goToAuth() async {
    await ServiceLocator.localStorage.setOnboardingSeen(true);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AuthScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      body: Stack(
        children: [
          // ── BACKGROUND GLOW ──
          AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            top: -100,
            right: _currentPage == 0 ? -50 : _currentPage == 1 ? 50 : 150,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    onboardingPages[_currentPage].accentColor.withValues(alpha: 0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // ── SKIP BUTTON ──
          Positioned(
            top: 56,
            right: 24,
            child: TextButton(
              onPressed: _goToAuth,
              child: Text(
                'Skip',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 14,
                ),
              ),
            ),
          ),

          // ── MAIN CONTENT ──
          SafeArea(
            child: Column(
              children: [
                // ── PAGE VIEW ──
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: onboardingPages.length,
                    onPageChanged: (i) {
                      setState(() {
                        _currentPage = i;
                        _isLastPage = i == onboardingPages.length - 1;
                      });
                    },
                    itemBuilder: (ctx, i) => OnboardingPageWidget(
                      page: onboardingPages[i],
                    ),
                  ),
                ),

                // ── DOTS INDICATOR ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingPages.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == i ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: _currentPage == i
                            ? onboardingPages[_currentPage].accentColor
                            : Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // ── BOTTOM BUTTONS ──
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    children: [
                      // BACK button
                      if (_currentPage > 0)
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              '← Back',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                        ),
                      if (_currentPage > 0) const SizedBox(width: 12),

                      // NEXT / GET STARTED button
                      Expanded(
                        flex: 2,
                        child: GestureDetector(
                          onTap: _isLastPage
                              ? _goToAuth
                              : () {
                                  _pageController.nextPage(
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeInOut,
                                  );
                                },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  onboardingPages[_currentPage].accentColor,
                                  onboardingPages[_currentPage]
                                      .accentColor
                                      .withValues(alpha: 0.7),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: onboardingPages[_currentPage]
                                      .accentColor
                                      .withValues(alpha: 0.4),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                )
                              ],
                            ),
                            child: Text(
                              _isLastPage ? 'Shuru Karte Hain 🚀' : 'Next →',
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
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// ONBOARDING PAGE WIDGET
// ════════════════════════════════════════════════════════════════════════════

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingPage page;

  const OnboardingPageWidget({Key? key, required this.page}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // ── TAG LABEL ──
          FadeInDown(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: page.accentColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: page.accentColor.withValues(alpha: 0.4),
                ),
              ),
              child: Text(
                page.tag,
                style: TextStyle(
                  color: page.accentColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // ── VISUAL AREA ──
          FadeIn(
            delay: const Duration(milliseconds: 200),
            child: _buildVisual(page),
          ),
          const SizedBox(height: 24),

          // ── TITLE ──
          FadeInLeft(
            delay: const Duration(milliseconds: 300),
            child: Text(
              page.title,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // ── SUBTITLE ──
          FadeInLeft(
            delay: const Duration(milliseconds: 400),
            child: Text(
              page.subtitle,
              style: TextStyle(
                fontSize: 14,
                color: page.accentColor,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ── STATS ROW ──
          FadeInUp(
            delay: const Duration(milliseconds: 450),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: page.accentColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: page.accentColor.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          page.statValue1,
                          style: TextStyle(
                            color: page.accentColor,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          page.statLabel1,
                          style: TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: page.accentColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: page.accentColor.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          page.statValue2,
                          style: TextStyle(
                            color: page.accentColor,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          page.statLabel2,
                          style: TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // ── DESCRIPTION ──
          FadeInUp(
            delay: const Duration(milliseconds: 500),
            child: Text(
              page.description,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.65),
                fontSize: 13,
                height: 1.7,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // ── BULLET POINTS ──
          FadeInUp(
            delay: const Duration(milliseconds: 600),
            child: Column(
              children: page.bulletPoints
                  .map(
                    (point) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(top: 6),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: page.accentColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              point,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildVisual(OnboardingPage page) {
    switch (page.visualType) {
      case 'decay_chart':
        return _buildDecayChart(page);
      case 'market_bars':
        return _buildMarketBars(page);
      case 'brain_card':
        return _buildBrainCard(page);
      default:
        return const SizedBox.shrink();
    }
  }

  // ── PAGE 1 VISUAL — DECAY CHART ──
  Widget _buildDecayChart(OnboardingPage page) {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Skill Retention Over Time',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              Text(
                'Last 90 days',
                style: TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 22,
                      getTitlesWidget: (value, meta) {
                        if (value == 0) return const Text('0', style: TextStyle(color: Colors.white54, fontSize: 10));
                        if (value == 30) return const Text('30', style: TextStyle(color: Colors.white54, fontSize: 10));
                        if (value == 60) return const Text('60', style: TextStyle(color: Colors.white54, fontSize: 10));
                        if (value == 90) return const Text('90', style: TextStyle(color: Colors.white54, fontSize: 10));
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (value, meta) {
                        if (value == 0) return const Text('0%', style: TextStyle(color: Colors.white54, fontSize: 10));
                        if (value == 50) return const Text('50%', style: TextStyle(color: Colors.white54, fontSize: 10));
                        if (value == 100) return const Text('100%', style: TextStyle(color: Colors.white54, fontSize: 10));
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                minX: 0,
                maxX: 90,
                minY: 0,
                maxY: 100,
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 100),
                      FlSpot(10, 72),
                      FlSpot(20, 52),
                      FlSpot(30, 37),
                      FlSpot(45, 22),
                      FlSpot(60, 13),
                      FlSpot(90, 5),
                    ],
                    isCurved: true,
                    color: const Color(0xFFF87171),
                    barWidth: 2.5,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: const Color(0xFFF87171).withValues(alpha: 0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Day 0\n100%',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 10,
                ),
              ),
              const Text(
                'Day 45\n22% ⚠️',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFFBBF24),
                  fontSize: 10,
                ),
              ),
              const Text(
                'Day 90\n5% 💀',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFF87171),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── PAGE 2 VISUAL — MARKET BARS ──
  Widget _buildMarketBars(OnboardingPage page) {
    final items = [
      {'role': 'Shopify Dev', 'ratio': 5.6, 'color': AppTheme.success, 'label': '5.6x 🔥'},
      {'role': 'React Dev', 'ratio': 0.27, 'color': AppTheme.danger, 'label': '0.27x ❌'},
      {'role': 'Tech Writer', 'ratio': 6.5, 'color': AppTheme.success, 'label': '6.5x 🔥'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Jobs vs Candidates (India)',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 12),
          ...items.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 80,
                    child: Text(
                      item['role'] as String,
                      style: TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 10,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: ((item['ratio'] as double) / 7).clamp(0.05, 1.0),
                          child: Container(
                            height: 20,
                            decoration: BoxDecoration(
                              color: (item['color'] as Color).withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    item['label'] as String,
                    style: TextStyle(
                      color: item['color'] as Color,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  // ── PAGE 3 VISUAL — BRAIN INTELLIGENCE CARD ──
  Widget _buildBrainCard(OnboardingPage page) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF6366F1).withValues(alpha: 0.15),
            const Color(0xFF22D3EE).withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF6366F1).withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.psychology, color: AppTheme.primary, size: 20),
              SizedBox(width: 8),
              Text(
                'Smart Career Intelligence',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: Colors.white.withValues(alpha: 0.08)),
          const SizedBox(height: 8),
          _insightRow(
            skillName: 'React',
            retention: '38%',
            retentionColor: AppTheme.danger,
            marketLabel: '0.27x ❌ Dead',
            marketColor: AppTheme.danger,
            action: 'PIVOT → Shopify 🔥',
            actionColor: AppTheme.warning,
          ),
          const SizedBox(height: 8),
          Divider(color: Colors.white.withValues(alpha: 0.08)),
          const SizedBox(height: 8),
          _insightRow(
            skillName: 'Python',
            retention: '22%',
            retentionColor: AppTheme.danger,
            marketLabel: '3.2x ✅ Strong',
            marketColor: AppTheme.success,
            action: 'REVIVE ASAP ✅',
            actionColor: AppTheme.success,
          ),
        ],
      ),
    );
  }

  Widget _insightRow({
    required String skillName,
    required String retention,
    required Color retentionColor,
    required String marketLabel,
    required Color marketColor,
    required String action,
    required Color actionColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              skillName,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            Text(
              retention,
              style: TextStyle(
                color: retentionColor,
                fontSize: 12,
              ),
            ),
          ],
        ),
        Icon(Icons.arrow_forward, color: Colors.white.withValues(alpha: 0.3), size: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              marketLabel,
              style: TextStyle(
                color: marketColor,
                fontSize: 11,
              ),
            ),
            Text(
              action,
              style: TextStyle(
                color: actionColor,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }
}