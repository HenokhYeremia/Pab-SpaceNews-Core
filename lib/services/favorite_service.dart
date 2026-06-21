import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/article_model.dart';

class FavoriteService {
  FavoriteService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;
  CollectionReference<Map<String, dynamic>> get _favorites =>
      _firestore.collection('favorites');

  Stream<QuerySnapshot<Map<String, dynamic>>> watchFavorites() =>
      _favorites.snapshots();

  Stream<bool> watchIsFavorite(int articleId) => _favorites
      .doc('$articleId')
      .snapshots()
      .map((document) => document.exists);

  Future<void> add(ArticleModel article) => _favorites.doc('${article.id}').set(
    {'id': article.id, 'title': article.title, 'imageUrl': article.imageUrl},
  );

  Future<void> remove(int articleId) => _favorites.doc('$articleId').delete();

  Future<void> toggle(ArticleModel article) async {
    final reference = _favorites.doc('${article.id}');
    final snapshot = await reference.get();
    if (snapshot.exists) {
      await reference.delete();
    } else {
      await add(article);
    }
  }
}
