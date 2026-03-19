import 'package:flutter/material.dart';

import '../../domain/entities/lesson.dart';

class LessonCard extends StatelessWidget {
  const LessonCard({
    super.key,
    required this.lesson,
    required this.index,
    required this.onFavoriteTap,
  });

  final Lesson lesson;
  final int index;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    final delay = index * 90;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + delay),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0E5A8A).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${lesson.id}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF0E5A8A),
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  const Spacer(),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.9, end: lesson.isFavorite ? 1.15 : 1),
                    duration: const Duration(milliseconds: 250),
                    builder: (context, scale, icon) {
                      return Transform.scale(scale: scale, child: icon);
                    },
                    child: IconButton.filledTonal(
                      onPressed: onFavoriteTap,
                      style: IconButton.styleFrom(
                        backgroundColor: lesson.isFavorite
                            ? const Color(0xFFF28F3B).withValues(alpha: 0.16)
                            : const Color(0xFF0E5A8A).withValues(alpha: 0.08),
                      ),
                      icon: Icon(
                        lesson.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: lesson.isFavorite
                            ? const Color(0xFFF28F3B)
                            : const Color(0xFF0E5A8A),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Hero(
                tag: 'lesson-${lesson.id}',
                child: Material(
                  color: Colors.transparent,
                  child: Text(
                    lesson.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                lesson.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
