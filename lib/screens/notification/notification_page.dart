import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  static const _notifications = [
    (
      'ISS Mission Updated',
      'Mission operations published a new status update.',
      '2 minutes ago',
      Icons.satellite_alt_outlined,
    ),
    (
      'NASA Published New Article',
      'A new science story is now available to read.',
      '18 minutes ago',
      Icons.article_outlined,
    ),
    (
      'New SpaceX Launch',
      'A launch schedule update has just been announced.',
      '1 hour ago',
      Icons.rocket_launch_outlined,
    ),
    (
      'Breaking News Available',
      'A major story is developing in the space industry.',
      '3 hours ago',
      Icons.campaign_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final side = width > 900 ? (width - 860) / 2 : 20.0;
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.fromLTRB(side, 24, side, 32),
        children: [
          Text(
            'Notifications',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 6),
          Text(
            'The latest updates from your newsroom',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 28),
          for (var index = 0; index < _notifications.length; index++)
            _TimelineItem(
              item: _notifications[index],
              isFirst: index == 0,
              isLast: index == _notifications.length - 1,
            ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.item,
    required this.isFirst,
    required this.isLast,
  });
  final (String, String, String, IconData) item;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 52,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Positioned(
                  top: isFirst ? 21 : 0,
                  bottom: isLast ? 16 : 0,
                  child: Container(width: 2, color: const Color(0xFFE5E7EB)),
                ),
                Positioned(
                  top: 0,
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: isFirst
                          ? Theme.of(context).colorScheme.primary
                          : const Color(0xFFF0F0FF),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: const [
                        BoxShadow(color: Color(0x101E1E2D), blurRadius: 10),
                      ],
                    ),
                    child: Icon(
                      item.$4,
                      size: 19,
                      color: isFirst
                          ? Colors.white
                          : Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0x0D1E1E2D)),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x071E1E2D),
                      blurRadius: 16,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.$1,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        if (isFirst)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.$2,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(height: 1.4),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 14,
                          color: Color(0xFF9CA3AF),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          item.$3,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: const Color(0xFF9CA3AF)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
