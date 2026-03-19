import '../entities/lesson.dart';
import '../repositories/lessons_repository.dart';

class ObserveLessonsUseCase {
  const ObserveLessonsUseCase(this._repository);

  final LessonsRepository _repository;

  Stream<List<Lesson>> call() => _repository.watchLessons();
}
