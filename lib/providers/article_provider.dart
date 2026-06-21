import 'package:flutter/foundation.dart';

import '../models/article_model.dart';
import '../services/api_service.dart';

class ArticleProvider extends ChangeNotifier {
  ArticleProvider({ApiService? apiService})
    : _apiService = apiService ?? ApiService();

  final ApiService _apiService;
  List<ArticleModel> _articles = const [];
  bool _isLoading = false;
  String? _error;

  List<ArticleModel> get articles => _articles;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ArticleModel? findById(int id) {
    for (final article in _articles) {
      if (article.id == id) return article;
    }
    return null;
  }

  Future<void> loadArticles({bool force = false}) async {
    if (_isLoading || (_articles.isNotEmpty && !force)) return;
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _articles = await _apiService.fetchArticles();
    } catch (error) {
      _error = error.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
