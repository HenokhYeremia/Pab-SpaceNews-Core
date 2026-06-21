import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/article_model.dart';

class ApiService {
  static final Uri _articlesUri = Uri.parse(
    'https://api.spaceflightnewsapi.net/v4/articles/?limit=20',
  );

  Future<List<ArticleModel>> fetchArticles() async {
    final response = await http
        .get(_articlesUri)
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Unable to load news (${response.statusCode}).');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final results = body['results'] as List<dynamic>? ?? const [];
    return results
        .map((item) => ArticleModel.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }
}
