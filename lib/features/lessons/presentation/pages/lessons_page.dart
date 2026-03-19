import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../view_models/lessons_cubit.dart';
import '../widgets/lesson_card.dart';
import '../widgets/metric_chip.dart';

class LessonsPage extends StatelessWidget {
  const LessonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: context.read<LessonsCubit>().refresh,
        label: const Text('Обновить'),
        icon: const Icon(Icons.sync),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF8EE), Color(0xFFF7F4EE), Color(0xFFEAF2F7)],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<LessonsCubit, LessonsState>(
            builder: (context, state) {
              final displayedLessons = state.displayedLessons;

              return RefreshIndicator(
                onRefresh: context.read<LessonsCubit>().refresh,
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Домашнее\nзадание 36',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineMedium,
                                  ),
                                ),
                                AnimatedRotation(
                                  turns: state.status == LessonsStatus.loading
                                      ? 1
                                      : 0,
                                  duration: const Duration(milliseconds: 700),
                                  child: Container(
                                    width: 58,
                                    height: 58,
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFF0E5A8A,
                                      ).withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: const Icon(
                                      Icons.school_rounded,
                                      color: Color(0xFF0E5A8A),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Проект показывает BLoC как ViewModel, GetIt для DI, Dio для API, Drift для локального хранения и несколько видов анимаций в интерфейсе.',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 18),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                MetricChip(
                                  label: 'Все уроки',
                                  value: '${state.lessons.length}',
                                  color: const Color(0xFF0E5A8A),
                                ),
                                MetricChip(
                                  label: 'Избранное в Drift',
                                  value: '${state.favoritesCount}',
                                  color: const Color(0xFFF28F3B),
                                ),
                                const MetricChip(
                                  label: 'Архитектура',
                                  value: 'MVVM + BLoC',
                                  color: Color(0xFF2F7D32),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                FilterChip(
                                  label: const Text('Все уроки'),
                                  selected: !state.highlightFavorites,
                                  onSelected: (_) {
                                    if (state.highlightFavorites) {
                                      context
                                          .read<LessonsCubit>()
                                          .toggleFavoritesFilter();
                                    }
                                  },
                                ),
                                FilterChip(
                                  label: const Text('Только избранное'),
                                  selected: state.highlightFavorites,
                                  onSelected: (_) {
                                    if (!state.highlightFavorites) {
                                      context
                                          .read<LessonsCubit>()
                                          .toggleFavoritesFilter();
                                    }
                                  },
                                ),
                              ],
                            ),
                            if (state.errorMessage != null) ...[
                              const SizedBox(height: 18),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.red.shade50,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  state.errorMessage!,
                                  style: TextStyle(color: Colors.red.shade800),
                                ),
                              ),
                            ],
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                    if (state.status == LessonsStatus.loading &&
                        state.lessons.isEmpty)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (displayedLessons.isEmpty)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: _EmptyState(),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                        sliver: SliverList.separated(
                          itemBuilder: (context, index) {
                            final lesson = displayedLessons[index];
                            return LessonCard(
                              lesson: lesson,
                              index: index,
                              onFavoriteTap: () {
                                context.read<LessonsCubit>().toggleFavorite(
                                  lesson,
                                );
                              },
                            );
                          },
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 14),
                          itemCount: displayedLessons.length,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.auto_awesome,
                size: 54,
                color: Color(0xFFF28F3B),
              ),
              const SizedBox(height: 14),
              Text(
                'Пока нет избранных уроков',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Нажмите на сердце у любого элемента, и запись сохранится в локальную базу Drift.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
