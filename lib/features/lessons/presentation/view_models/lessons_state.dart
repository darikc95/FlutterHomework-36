part of 'lessons_cubit.dart';

class LessonsState extends Equatable {
  const LessonsState({
    this.status = LessonsStatus.initial,
    this.lessons = const [],
    this.errorMessage,
    this.highlightFavorites = false,
  });

  final LessonsStatus status;
  final List<Lesson> lessons;
  final String? errorMessage;
  final bool highlightFavorites;

  int get favoritesCount => lessons.where((lesson) => lesson.isFavorite).length;

  List<Lesson> get displayedLessons => highlightFavorites
      ? lessons.where((lesson) => lesson.isFavorite).toList()
      : lessons;

  LessonsState copyWith({
    LessonsStatus? status,
    List<Lesson>? lessons,
    String? errorMessage,
    bool clearErrorMessage = false,
    bool? highlightFavorites,
  }) {
    return LessonsState(
      status: status ?? this.status,
      lessons: lessons ?? this.lessons,
      errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
      highlightFavorites: highlightFavorites ?? this.highlightFavorites,
    );
  }

  @override
  List<Object?> get props => [status, lessons, errorMessage, highlightFavorites];
}

enum LessonsStatus { initial, loading, success, failure }
