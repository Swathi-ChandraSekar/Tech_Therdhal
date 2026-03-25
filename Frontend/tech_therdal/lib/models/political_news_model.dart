class PoliticalNews {
  final String title;
  final String category;
  final String summary;

  PoliticalNews({
    required this.title,
    required this.category,
    required this.summary,
  });

  factory PoliticalNews.fromJson(Map<String, dynamic> json) {
    return PoliticalNews(
      title: json['title'] ?? '',
      category: json['category'] ?? 'General',
      summary: json['summary'] ?? '',
    );
  }
}
