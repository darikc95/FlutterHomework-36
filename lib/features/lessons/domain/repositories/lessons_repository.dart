import '../entities/lesson.dart';

abstract class LessonsRepository {
  Stream<List<Lesson>> watchLessons();

  Future<void> refreshLessons();

  Future<void> toggleFavorite(Lesson lesson);
}
