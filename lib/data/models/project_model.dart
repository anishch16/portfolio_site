class ProjectModel {
  final String id;
  final String title;
  final String role;
  final String year;
  final String category;
  final String company;
  final List<String> tags;
  final String summary;
  final String problem;
  final String solution;
  final String? metric;
  final String imagePath;
  final String? playStoreUrl;
  final String? githubUrl;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.role,
    required this.year,
    required this.category,
    required this.company,
    required this.tags,
    required this.summary,
    required this.problem,
    required this.solution,
    required this.imagePath,
    this.metric,
    this.playStoreUrl,
    this.githubUrl,
  });
}

class CapabilityModel {
  final String title;
  final String description;

  const CapabilityModel({
    required this.title,
    required this.description,
  });
}

class SocialLinkModel {
  final String label;
  final String url;

  const SocialLinkModel({
    required this.label,
    required this.url,
  });
}

class EducationModel {
  final String degree;
  final String institution;
  final String dateRange;

  const EducationModel({
    required this.degree,
    required this.institution,
    required this.dateRange,
  });
}
