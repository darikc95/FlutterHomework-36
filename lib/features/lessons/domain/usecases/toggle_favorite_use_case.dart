import '../entities/lesson.dart';
import '../repositories/lessons_repository.dart';

class ToggleFavoriteUseCase {
  const ToggleFavoriteUseCase(this._repository);

  final LessonsRepository _repository;

  Future<void> call(Lesson lesson) => _repository.toggleFavorite(lesson);
}
