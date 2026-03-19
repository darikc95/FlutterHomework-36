import '../repositories/lessons_repository.dart';

class RefreshLessonsUseCase {
  const RefreshLessonsUseCase(this._repository);

  final LessonsRepository _repository;

  Future<void> call() => _repository.refreshLessons();
}
