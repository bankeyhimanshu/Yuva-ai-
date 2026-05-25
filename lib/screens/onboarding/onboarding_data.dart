import 'package:flutter/material.dart';

class OnboardingPage {
  final String tag;
  final String emoji;
  final String title;
  final String subtitle;
  final String description;
  final String statLabel1;
  final String statValue1;
  final String statLabel2;
  final String statValue2;
  final Color accentColor;
  final List<String> bulletPoints;
  final String visualType;

  const OnboardingPage({
    required this.tag,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.statLabel1,
    required this.statValue1,
    required this.statLabel2,
    required this.statValue2,
    required this.accentColor,
    required this.bulletPoints,
    required this.visualType,
  });
}

const List<OnboardingPage> onboardingPages = [
  // ─── PAGE 1 — SKILL DECAY TRACKER ───
  OnboardingPage(
    tag: 'PROBLEM #1',
    emoji: '📉',
    title: 'Teri Skills\nRust Ho Rahi Hain',
    subtitle: '68% students 6 mahine mein seekhi hui\nskills bhool jaate hain. Tu bhi?',
    description:
        'Rahul ne React seekha. 45 din practice nahi ki. '
        'Ab uski retention sirf 28% reh gayi — '
        'lekin kisi ne nahi bataya. '
        'YuvaAI ka Skill Decay Tracker '
        'Ebbinghaus algorithm se har skill ki '
        'health real-time track karta hai.',
    statLabel1: 'Skills forgotten',
    statValue1: '68%',
    statLabel2: 'Avg time to forget',
    statValue2: '45 days',
    accentColor: Color(0xFFF87171),
    bulletPoints: [
      '🔬 Ebbinghaus Forgetting Curve algorithm',
      '🔴 Critical skill alerts daily at 8 PM',
      '⚡ Practice quiz se retention boost hoti hai',
    ],
    visualType: 'decay_chart',
  ),

  // ─── PAGE 2 — SKILL ARBITRAGE ───
  OnboardingPage(
    tag: 'PROBLEM #2',
    emoji: '📊',
    title: 'Sab Ek Hi Career\nKyun Choose Karte Hain?',
    subtitle: '82% popular careers already dead hain.\nReact Developer: 45,000 log, 12,000 jobs.',
    description:
        'Sabne bola React seekho — Rahul ne seekha. '
        '8,000 jobs, 25,000 candidates. '
        'Rahul aaj bhi unemployed hai. '
        'YuvaAI ka Skill Arbitrage Finder real market '
        'data dikhata hai — kaunsa career Blue Ocean '
        'hai aur kahan opportunity actually exist karti hai.',
    statLabel1: 'Oversaturated careers',
    statValue1: '82%',
    statLabel2: 'Top hidden opportunity',
    statValue2: '6.5x',
    accentColor: Color(0xFF22D3EE),
    bulletPoints: [
      '🔥 Blue Ocean careers with 3x-6x job ratio',
      '📈 Real openings vs candidates data',
      '💰 Salary ranges + growth trends',
    ],
    visualType: 'market_bars',
  ),

  // ─── PAGE 3 — COMBINED INTELLIGENCE ───
  OnboardingPage(
    tag: 'OUR SOLUTION',
    emoji: '🧠',
    title: 'Smart Career\nIntelligence Engine',
    subtitle: 'Sirf ye nahi batata — "practice karo".\nYe batata hai — "kya practice worth it hai".',
    description:
        'Jab dono features combine hote hain toh '
        'magic hota hai. Agar teri React skill '
        'decay ho rahi hai AND React market dead hai — '
        'YuvaAI bolta hai PIVOT karo Shopify pe. '
        'Agar Python decay ho rahi hai '
        'AND Python market strong hai — '
        'REVIVE karo aaj. Tera time precious hai.',
    statLabel1: 'Wrong students',
    statValue1: '73%',
    statLabel2: 'Months wasted',
    statValue2: '8-12',
    accentColor: Color(0xFF6366F1),
    bulletPoints: [
      '🔴 Decaying + Dead market → PIVOT suggestion',
      '✅ Decaying + Good market → REVIVE suggestion',
      '⏱️ Time ROI calculator — kahan time lagana worth it',
    ],
    visualType: 'brain_card',
  ),
];