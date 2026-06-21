import 'package:flutter/material.dart';

import '../../models/article_model.dart';
import '../../services/favorite_service.dart';
import '../../widgets/network_image_view.dart';

class DetailPage extends StatelessWidget {
  DetailPage({required this.article, super.key});

  final ArticleModel article;
  final FavoriteService _favoriteService = FavoriteService();

  Future<void> _toggle(BuildContext context) async {
    try {
      await _favoriteService.toggle(article);
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to update favorite: $error')),
      );
    }
  }

  String get _publishedDate {
    final value = article.publishedAt;
    if (value == null) return 'Recently published';
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[value.month - 1]} ${value.day}, ${value.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back_rounded),
          ),
        ),
        title: const Text('Article'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: MediaQuery.sizeOf(context).width < 650
                          ? 1.25
                          : 2.1,
                      child: NetworkImageView(
                        url: article.imageUrl,
                        width: double.infinity,
                        height: double.infinity,
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    Positioned(
                      right: 16,
                      top: 16,
                      child: StreamBuilder<bool>(
                        stream: _favoriteService.watchIsFavorite(article.id),
                        initialData: false,
                        builder: (context, snapshot) => Material(
                          color: Colors.white,
                          elevation: 2,
                          shadowColor: const Color(0x241E1E2D),
                          shape: const CircleBorder(),
                          child: IconButton(
                            tooltip: snapshot.data == true
                                ? 'Remove favorite'
                                : 'Add favorite',
                            onPressed: () => _toggle(context),
                            icon: Icon(
                              snapshot.data == true
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: snapshot.data == true
                                  ? const Color(0xFFEF4444)
                                  : const Color(0xFF1E1E2D),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        article.newsSite.toUpperCase(),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: .5,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 15,
                      color: Color(0xFF9CA3AF),
                    ),
                    Text(
                      _publishedDate,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  article.title,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    height: 1.15,
                    fontSize: MediaQuery.sizeOf(context).width < 650 ? 30 : 40,
                  ),
                ),
                const SizedBox(height: 28),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0x0D1E1E2D)),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x071E1E2D),
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 4,
                            height: 22,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Story summary',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(
                        article.summary.isEmpty
                            ? 'No summary is available for this saved article.'
                            : article.summary,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.75,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
