import 'models/project_model.dart';

class PortfolioData {
  PortfolioData._();

  static const String name = 'Anish Chaulagain';
  static const String monogram = 'AC';
  static const String title = 'Flutter Developer | Mobile App Engineer';
  static const String location = 'Kathmandu, Nepal';
  static const String email = 'chaulagainanish16@gmail.com';
  static const String phone = '+977-9865499496';
  static const String resumeUrl =
      'https://drive.google.com/file/d/12BLYLP1xbXXPS4AEN_UZOm4kR242s3KB/view?usp=sharing';
  static const String githubUrl = 'https://github.com/anishchaulagain16';
  static const String linkedInUrl =
      'https://www.linkedin.com/in/anish-c-a9a202218';

  static const String manifesto =
      'I design and ship production Flutter systems — clean architecture, offline-first resilience, and interfaces that feel inevitable in someone’s pocket.';

  static const String aboutBio =
      'Results-driven Flutter Developer with 3+ years building, testing, and shipping production-grade iOS and Android apps. Proficient in Dart, Bloc/Cubit, Riverpod, and GetX with deep expertise in Clean Architecture and test-driven development. Proven track record integrating Firebase, REST APIs, payment gateways, and offline-first architectures across media, healthcare, fintech, and transport.';

  static const String contactLine =
      'Open to freelance projects and full-time roles. Based in Kathmandu.';

  static const List<String> orbitLabels = [
    'Dart',
    'Flutter',
    'Firebase',
    'BLoC',
    'Dio',
    'SQLite',
    'Clean Arch',
    'FCM',
  ];

  static const List<String> marqueeItems = [
    'Flutter',
    'Mobile Engineer',
    'Clean Architecture',
    'Offline-first',
    'Firebase',
    'BLoC',
    'REST / Dio',
    'Performance',
    'Kathmandu',
    'Let’s Build',
  ];

  static const List<CapabilityModel> capabilities = [
    CapabilityModel(
      title: 'App Planning',
      description:
          'Scope, flows, and technical direction so the build starts clear and stays shippable.',
    ),
    CapabilityModel(
      title: 'Flutter Apps',
      description:
          'Production iOS and Android apps with polished UX and maintainable Dart codebases.',
    ),
    CapabilityModel(
      title: 'Clean Architecture',
      description:
          'Layered structure, testable domains, and clear boundaries that scale with the team.',
    ),
    CapabilityModel(
      title: 'Offline-first',
      description:
          'Local persistence and sync patterns that keep apps useful when the network drops.',
    ),
    CapabilityModel(
      title: 'Integrations',
      description:
          'Firebase, REST/Dio, payments, maps, push, and the glue that ties products together.',
    ),
    CapabilityModel(
      title: 'Performance & QA',
      description:
          'Profiling, regression checks, and release discipline so updates stay smooth.',
    ),
  ];

  static const EducationModel education = EducationModel(
    degree:
        'Bachelor of Science in Computer Science and Information Technology (BSc. CSIT)',
    institution: 'Tribhuvan University, Madan Bhandari Memorial College',
    dateRange: 'April 2021 – September 2025',
  );

  static const List<SocialLinkModel> socials = [
    SocialLinkModel(label: 'GitHub', url: githubUrl),
    SocialLinkModel(label: 'LinkedIn', url: linkedInUrl),
  ];

  /// Company experience + projects, newest employer first.
  static const List<WorkCompanyGroup> workGroups = [
    WorkCompanyGroup(
      company: 'Ankaek Pvt. Ltd.',
      role: 'Flutter Developer',
      dateRange: '04/2024 – Present',
      website: 'https://ankaek.com/',
      summary:
          'Shipped production Flutter apps across social, identity, and parking products — from feed modules and push notifications to encrypted multi-persona profiles and payment integrations.',
      projectIds: ['aok', 'connect_persona', 'lahv'],
    ),
    WorkCompanyGroup(
      company: 'Ayata Inc.',
      role: 'Flutter Developer',
      dateRange: '01/2023 – 04/2024',
      website: 'https://ayata.com.np',
      summary:
          'Built and maintained high-traffic consumer and field-worker apps spanning media streaming, offline healthcare data collection, and nationwide bus ticketing.',
      projectIds: ['dishhome', 'asha', 'kilindar'],
    ),
  ];
}

class WorkCompanyGroup {
  final String company;
  final String role;
  final String dateRange;
  final String website;
  final String summary;
  final List<String> projectIds;

  const WorkCompanyGroup({
    required this.company,
    required this.role,
    required this.dateRange,
    required this.website,
    required this.summary,
    required this.projectIds,
  });

  List<ProjectModel> get projects => projectIds
      .map(
        (id) => featuredProjects.firstWhere(
          (p) => p.id == id,
          orElse: () => featuredProjects.first,
        ),
      )
      .toList();
}

const featuredProjects = <ProjectModel>[
  ProjectModel(
    id: 'dishhome',
    title: 'myDishHome',
    role: 'Flutter Developer',
    year: '2023',
    category: 'Media',
    company: 'Ayata Inc.',
    tags: ['MVVM', 'Firebase', 'Payments'],
    summary:
        'Self-service app for DishHome customers with 1M+ Play Store downloads.',
    problem:
        'Customers needed reliable billing, support, and account tools at national scale.',
    solution:
        'Clean Architecture + MVVM with Firebase auth, Maps, and Khalti/eSewa gateways.',
    metric: '1M+ downloads',
    imagePath: 'assets/images/dishhome.webp',
    playStoreUrl:
        'https://play.google.com/store/apps/details?id=com.shirantech.dishhome',
  ),
  ProjectModel(
    id: 'asha',
    title: 'AshaConnect',
    role: 'Flutter Developer',
    year: '2023',
    category: 'Healthcare',
    company: 'Ayata Inc.',
    tags: ['GetX', 'SQLite', 'Offline-first'],
    summary:
        'Offline-first health data collection for rural healthcare workers.',
    problem:
        'Field workers lose data when connectivity drops in remote regions.',
    solution:
        'Local SQLite persistence with background sync when the network returns.',
    imagePath: 'assets/images/asha.webp',
    playStoreUrl:
        'https://play.google.com/store/apps/details?id=com.asha.ashaconnect',
  ),
  ProjectModel(
    id: 'aok',
    title: 'a-OK',
    role: 'Flutter Developer',
    year: '2024',
    category: 'Social',
    company: 'Ankaek Pvt. Ltd.',
    tags: ['Cubit', 'FCM', 'Media'],
    summary:
        'Social gratitude app for sending and receiving acts of kindness.',
    problem:
        'Feed/story media needed smooth pagination and reliable push alerts.',
    solution:
        'Cubit-driven feed with CachedNetworkImage, video disposal, and FCM.',
    imagePath: 'assets/images/aok.webp',
    playStoreUrl: 'https://play.google.com/store/apps/details?id=com.a_ok',
  ),
  ProjectModel(
    id: 'connect_persona',
    title: 'Connect Persona',
    role: 'Flutter Developer',
    year: '2024',
    category: 'Productivity',
    company: 'Ankaek Pvt. Ltd.',
    tags: ['BLoC', 'GoRouter', 'Security'],
    summary:
        'Multi-identity profile app for controlled information sharing.',
    problem:
        'Users needed multiple personas without leaking private identity data.',
    solution:
        'Encrypted storage, Firebase Auth, and a multi-persona dashboard.',
    imagePath: 'assets/images/connectPersona.webp',
    playStoreUrl:
        'https://play.google.com/store/apps/details?id=com.ankaek.aOKconnect',
  ),
  ProjectModel(
    id: 'lahv',
    title: 'Lahv+ Parking',
    role: 'Flutter Developer',
    year: '2024',
    category: 'Fintech',
    company: 'Ankaek Pvt. Ltd.',
    tags: ['Dio', 'Khalti', 'Bluetooth'],
    summary:
        'Smart parking for drivers and lot operators with invoice printing.',
    problem:
        'Lots needed vehicle capture, payments, and on-site thermal invoices.',
    solution:
        'Camera registration, Khalti payments, and Bluetooth printer flows.',
    imagePath: 'assets/images/lahv.webp',
    playStoreUrl:
        'https://play.google.com/store/apps/details?id=com.ankaek.lahvplus_parking_app',
  ),
  ProjectModel(
    id: 'kilindar',
    title: 'Kilindar Merchant',
    role: 'Flutter Developer',
    year: '2023',
    category: 'Transport',
    company: 'Ayata Inc.',
    tags: ['Dio', 'Bluetooth', 'REST'],
    summary:
        'Operator companion for public transport businesses in Nepal.',
    problem:
        'Complex seat maps and live availability broke ticketing reliability.',
    solution:
        'Fixed seat-layout rendering, live Dio feeds, and thermal printing.',
    imagePath: 'assets/images/kilinder.png',
    playStoreUrl:
        'https://play.google.com/store/apps/details?id=com.kilindar.merchant',
  ),
];
