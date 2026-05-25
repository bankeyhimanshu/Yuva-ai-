class MarketData {
  final String id;
  final String role;
  final int openings;
  final int candidates;
  final double ratio;
  final String salary;
  final String salaryMin;
  final String salaryMax;
  final String trend;
  final String trendDir;
  final String status;
  final List<String> requiredSkills;
  final String timeToLearn;
  final String whyOpportunity;
  final String category;

  const MarketData({
    required this.id,
    required this.role,
    required this.openings,
    required this.candidates,
    required this.ratio,
    required this.salary,
    required this.salaryMin,
    required this.salaryMax,
    required this.trend,
    required this.trendDir,
    required this.status,
    required this.requiredSkills,
    required this.timeToLearn,
    required this.whyOpportunity,
    required this.category,
  });

  static const List<MarketData> allJobs = [
    MarketData(
      id: 'technical_writer',
      role: 'Technical Writer (Dev)',
      openings: 5200,
      candidates: 800,
      ratio: 6.5,
      salary: '₹6-12L',
      salaryMin: '6',
      salaryMax: '12',
      trend: '+35%',
      trendDir: 'up',
      status: 'blue_ocean',
      requiredSkills: ['writing', 'javascript', 'documentation'],
      timeToLearn: '6-8 weeks',
      whyOpportunity: 'Most devs can\'t write well — you can stand out easily. '
          'Only 800 people compete for 5200 jobs.',
      category: 'writing',
    ),
    MarketData(
      id: 'shopify_dev',
      role: 'Shopify App Developer',
      openings: 3400,
      candidates: 600,
      ratio: 5.6,
      salary: '₹7-14L',
      salaryMin: '7',
      salaryMax: '14',
      trend: '+40%',
      trendDir: 'up',
      status: 'blue_ocean',
      requiredSkills: ['react', 'javascript', 'css'],
      timeToLearn: '2-3 months',
      whyOpportunity: 'Ecommerce boom — React skills directly transfer. '
          'Indian D2C market exploding.',
      category: 'development',
    ),
    MarketData(
      id: 'devops',
      role: 'DevOps Engineer',
      openings: 8500,
      candidates: 2100,
      ratio: 4.0,
      salary: '₹8-18L',
      salaryMin: '8',
      salaryMax: '18',
      trend: '+28%',
      trendDir: 'up',
      status: 'blue_ocean',
      requiredSkills: ['linux', 'docker', 'aws'],
      timeToLearn: '4-6 months',
      whyOpportunity: 'Every company needs DevOps — '
          'massive talent shortage in India.',
      category: 'devops',
    ),
    MarketData(
      id: 'chrome_ext',
      role: 'Chrome Extension Developer',
      openings: 1200,
      candidates: 200,
      ratio: 6.0,
      salary: '₹6-15L',
      salaryMin: '6',
      salaryMax: '15',
      trend: '+52%',
      trendDir: 'up',
      status: 'blue_ocean',
      requiredSkills: ['javascript', 'html', 'css'],
      timeToLearn: '3-4 weeks',
      whyOpportunity: 'Only 200 skilled devs in India — '
          'huge unmet demand. Fastest growing niche.',
      category: 'development',
    ),
    MarketData(
      id: 'qa_automation',
      role: 'QA Automation Engineer',
      openings: 6800,
      candidates: 1900,
      ratio: 3.6,
      salary: '₹5-12L',
      salaryMin: '5',
      salaryMax: '12',
      trend: '+22%',
      trendDir: 'up',
      status: 'moderate',
      requiredSkills: ['python', 'selenium', 'testing'],
      timeToLearn: '2-3 months',
      whyOpportunity: 'Testing automation growing rapidly — '
          'underrated field with solid demand.',
      category: 'testing',
    ),
    MarketData(
      id: 'react_dev',
      role: 'React.js Developer',
      openings: 12000,
      candidates: 45000,
      ratio: 0.27,
      salary: '₹3-8L',
      salaryMin: '3',
      salaryMax: '8',
      trend: 'Stable',
      trendDir: 'flat',
      status: 'red_ocean',
      requiredSkills: ['react', 'javascript'],
      timeToLearn: 'Market already crowded',
      whyOpportunity: 'Avoid unless exceptional — '
          '45,000 candidates fight for 12,000 jobs.',
      category: 'development',
    ),
    MarketData(
      id: 'data_scientist',
      role: 'Data Scientist',
      openings: 6500,
      candidates: 18000,
      ratio: 0.36,
      salary: '₹6-15L',
      salaryMin: '6',
      salaryMax: '15',
      trend: '-12%',
      trendDir: 'down',
      status: 'red_ocean',
      requiredSkills: ['python', 'ml', 'statistics'],
      timeToLearn: 'Market declining',
      whyOpportunity: 'Hype has created oversupply — '
          'AI tools replacing junior data scientists.',
      category: 'data',
    ),
  ];
}