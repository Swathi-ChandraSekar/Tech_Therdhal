class IssueModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final String area;
  final String severity;
  final String aiPriority;

  IssueModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.area,
    required this.severity,
    required this.aiPriority,
  });

  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      area: json['area'],
      severity: json['severity'],
      aiPriority: json['ai_priority'],
    );
  }
}