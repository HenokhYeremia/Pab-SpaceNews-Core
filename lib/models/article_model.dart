class ArticleModel {
  const ArticleModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.imageUrl,
    required this.newsSite,
    required this.publishedAt,
  });

  final int id;
  final String title;
  final String summary;
  final String imageUrl;
  final String newsSite;
  final DateTime? publishedAt;

  factory ArticleModel.fromJson(Map<String, dynamic> json) => ArticleModel(
    id: (json['id'] as num?)?.toInt() ?? 0,
    title: json['title'] as String? ?? 'Untitled',
    summary: json['summary'] as String? ?? '',
    imageUrl: json['image_url'] as String? ?? '',
    newsSite: json['news_site'] as String? ?? 'Unknown publisher',
    publishedAt: DateTime.tryParse(json['published_at'] as String? ?? ''),
  );

  factory ArticleModel.fromFavorite(Map<String, dynamic> data) => ArticleModel(
    id: (data['id'] as num?)?.toInt() ?? 0,
    title: data['title'] as String? ?? 'Untitled',
    summary: '',
    imageUrl: data['imageUrl'] as String? ?? '',
    newsSite: 'Saved article',
    publishedAt: null,
  );
}
