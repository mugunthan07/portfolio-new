class PortfolioData {
  static const String name = 'Mugunthan';
  static const String fullName = 'Mugunthan Ramalingam';
  static const String tagline = 'Flutter Developer & UI/UX Enthusiast';
  static const String email = 'mugunthanr06@gmail.com';
  static const String phone = '+91 7339393824';
  static const String location = 'Chennai, Tamil Nadu, India';
  static const String githubUrl = 'https://github.com/mugunthan07';
  static const String linkedinUrl = 'https://linkedin.com/in/mugunthanr06';


  static const String about = '''I'm a passionate Flutter developer with a strong focus on building 
beautiful, performant cross-platform applications. I love turning complex 
problems into simple, elegant solutions through clean code and thoughtful design.

With experience spanning mobile and web platforms, I bring ideas to life 
with pixel-perfect UIs, smooth animations, and robust architectures that scale.''';

  static const List<String> roles = [
    'Flutter Developer',
    'Mobile App Developer',
    'AI Integration Engineer',
    'Cross-Platform Engineer',
    'State Management Expert',
  ];

  static const List<SkillCategory> skills = [
    SkillCategory(
      category: 'Mobile Development',
      skills: [
        Skill(name: 'Flutter', level: 100),
        Skill(name: 'Dart', level: 98),
        Skill(name: 'Flutter Animations', level: 95),
        Skill(name: 'Flutter Web', level: 90),
      ],
    ),
    SkillCategory(
      category: 'Backend & Database',
      skills: [
        Skill(name: 'Firebase', level: 92),
        Skill(name: 'FCM (Push Notifications)', level: 90),
        Skill(name: 'Node.js', level: 80),
        Skill(name: 'SQLite', level: 85),
        Skill(name: 'Supabase', level: 82),
        Skill(name: 'MongoDB', level: 75),
        Skill(name: 'PostgreSQL', level: 74),
        Skill(name: 'Payment Integration', level: 85),
        Skill(name: 'AI Integration', level: 88),
      ],
    ),
    SkillCategory(
      category: 'AI & LLM Tools',
      skills: [
        Skill(name: 'Prompt Engineering', level: 90),
        Skill(name: 'OpenAI API', level: 85),
        Skill(name: 'Claude / Anthropic', level: 88),
        Skill(name: 'Claude Code', level: 86),
        Skill(name: 'MCP Server', level: 80),
      ],
    ),
    SkillCategory(
      category: 'Architecture & State Management',
      skills: [
        Skill(name: 'Riverpod', level: 95),
        Skill(name: 'Provider', level: 92),
        Skill(name: 'BLoC / Cubit', level: 90),
        Skill(name: 'MVVM', level: 92),
        Skill(name: 'MVC', level: 88),
        Skill(name: 'MVP', level: 82),
      ],
    ),
    SkillCategory(
      category: 'Tools & DevOps',
      skills: [
        Skill(name: 'Git & GitHub', level: 95),
        Skill(name: 'Postman', level: 90),
        Skill(name: 'Docker', level: 75),
        Skill(name: 'Kubernetes', level: 65),
        Skill(name: 'AWS', level: 68),
      ],
    ),
  ];

  static const List<Experience> experiences = [
    Experience(
      role: 'Software Engineer',
      company: 'Syncfusion',
      period: 'Nov 2023 – Present',
      location: 'Chennai, India',
      description: [
        'Built and improved Flutter UI widgets including Chat and Calendar controls, with a focus on reusable, production-grade components.',
        'Fixed bugs and shipped new features to make widgets faster, more stable, and easier to integrate.',
        'Integrated Firebase (Firestore, FCM) for live data updates and push notifications in sample applications.',
        'Used Provider, Riverpod, and SQLite for state management and local storage across sample apps.',
        'Collaborated closely with designers and developers to ensure pixel-perfect UI across all target platforms.',
        'Wrote technical documentation and articles explaining widget features, APIs, and usage patterns.',
        'Followed Agile practices, participated in code reviews, and maintained release notes using Git.',
      ],
      tech: ['Flutter', 'Dart', 'Firebase', 'Riverpod', 'Provider', 'SQLite', 'FCM', 'Git'],
    ),
  ];

  static const List<Project> projects = [
    Project(
      title: 'Smart QR Router',
      description:
          'A Flutter QR code scanner that intelligently detects what\'s in the code — website URLs, UPI payments, WhatsApp, Instagram, phone numbers or emails — and opens the right app automatically. No extra steps needed.',
      tech: ['Flutter', 'Riverpod', 'Mobile Scanner', 'URL Launcher', 'Connectivity Plus'],
      githubUrl: 'https://github.com/mugunthan07/scanner_app',
      liveUrl: '',
      featured: true,
      gradient: [0xFF00D4FF, 0xFF0099BB],
    ),
    Project(
      title: 'MG Expense Tracker',
      description:
          'A cross-platform expense tracking app with Firebase Authentication, card management (Debit/Credit/UPI), categorised expense tracking, and real-time sync via Cloud Firestore. Works on Android, iOS & Web.',
      tech: ['Flutter', 'Firebase Auth', 'Cloud Firestore', 'Riverpod'],
      githubUrl: 'https://github.com/mugunthan07/expense_tracker',
      liveUrl: '',
      featured: true,
      gradient: [0xFF7C3AED, 0xFF5B21B6],
    ),
    Project(
      title: 'Hive CRUD App',
      description:
          'A Flutter app demonstrating full Create, Read, Update and Delete operations using Hive for offline-first local storage. Clean architecture with type-safe Hive adapters.',
      tech: ['Flutter', 'Hive', 'Dart'],
      githubUrl: 'https://github.com/mugunthan07/hive_crud',
      liveUrl: '',
      featured: false,
      gradient: [0xFF10B981, 0xFF059669],
    ),
    Project(
      title: 'Diabetic Retinopathy Detection',
      description:
          'A machine learning project that detects diabetic retinopathy from retinal images using deep learning. Built as part of an IBM-backed academic project with classification across multiple severity stages.',
      tech: ['Python', 'Deep Learning', 'TensorFlow', 'Jupyter Notebook'],
      githubUrl: 'https://github.com/mugunthan07/Diabetic-retinopathy-detection',
      liveUrl: '',
      featured: false,
      gradient: [0xFFF59E0B, 0xFFD97706],
    ),
    Project(
      title: 'Employment Management System',
      description:
          'A web-based employment management system for handling employee records, attendance, payroll and HR workflows. Built with a clean dashboard UI.',
      tech: ['HTML', 'CSS', 'JavaScript'],
      githubUrl: 'https://github.com/mugunthan07/employment_management_system',
      liveUrl: '',
      featured: false,
      gradient: [0xFFEF4444, 0xFFDC2626],
    ),
    Project(
      title: 'Portfolio Website',
      description:
          'This very portfolio — built entirely with Flutter Web featuring smooth animations, a 3-breakpoint responsive layout, dark theme, and a modern glassmorphic design.',
      tech: ['Flutter Web', 'Dart', 'Google Fonts', 'Animated Text Kit'],
      githubUrl: 'https://github.com/mugunthan07/portfolio',
      liveUrl: '',
      featured: false,
      gradient: [0xFF6366F1, 0xFF4F46E5],
    ),
  ];
}

class SkillCategory {
  final String category;
  final List<Skill> skills;
  const SkillCategory({required this.category, required this.skills});
}

class Skill {
  final String name;
  final int level;
  const Skill({required this.name, required this.level});
}

class Experience {
  final String role;
  final String company;
  final String period;
  final String location;
  final List<String> description;
  final List<String> tech;
  const Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.location,
    required this.description,
    required this.tech,
  });
}

class Project {
  final String title;
  final String description;
  final List<String> tech;
  final String githubUrl;
  final String liveUrl;
  final bool featured;
  final List<int> gradient;
  const Project({
    required this.title,
    required this.description,
    required this.tech,
    required this.githubUrl,
    required this.liveUrl,
    required this.featured,
    required this.gradient,
  });
}
