import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/lesson.dart';
import '../../domain/usecases/observe_lessons_use_case.dart';
import '../../domain/usecases/refresh_lessons_use_case.dart';
import '../../domain/usecases/toggle_favorite_use_case.dart';

part 'lessons_state.dart';

class LessonsCubit extends Cubit<LessonsState> {
  LessonsCubit({
    required ObserveLessonsUseCase observeLessonsUseCase,
    required RefreshLessonsUseCase refreshLessonsUseCase,
    required ToggleFavoriteUseCase toggleFavoriteUseCase,
  })  : _observeLessonsUseCase = observeLessonsUseCase,
        _refreshLessonsUseCase = refreshLessonsUseCase,
        _toggleFavoriteUseCase = toggleFavoriteUseCase,
        super(const LessonsState());

  final ObserveLessonsUseCase _observeLessonsUseCase;
  final RefreshLessonsUseCase _refreshLessonsUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;

  StreamSubscription<List<Lesson>>? _subscription;

  Future<void> initialize() async {
    emit(state.copyWith(status: LessonsStatus.loading, clearErrorMessage: true));

    _subscription ??= _observeLessonsUseCase().listen(
      (lessons) {
        emit(
          state.copyWith(
            status: LessonsStatus.success,
            lessons: lessons,
            clearErrorMessage: true,
          ),
        );
      },
      onError: (Object error) {
        emit(
          state.copyWith(
            status: LessonsStatus.failure,
            errorMessage: error.toString(),
          ),
        );
      },
    );

    await refresh();
  }

  Future<void> refresh() async {
    emit(state.copyWith(status: LessonsStatus.loading, clearErrorMessage: true));

    try {
      await _refreshLessonsUseCase();
      emit(
        state.copyWith(
          status: state.lessons.isEmpty ? LessonsStatus.loading : LessonsStatus.success,
          clearErrorMessage: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: LessonsStatus.failure,
          errorMessage: 'Не удалось получить данные через Dio: $error',
        ),
      );
    }
  }

  Future<void> toggleFavorite(Lesson lesson) async {
    await _toggleFavoriteUseCase(lesson);
  }

  void toggleFavoritesFilter() {
    emit(
      state.copyWith(
        highlightFavorites: !state.highlightFavorites,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
