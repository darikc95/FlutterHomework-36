import 'package:drift/drift.dart';

import '../models/lesson_remote_model.dart';
import 'app_database.dart';

abstract class LessonsLocalDataSource {
  Stream<List<FavoriteLesson>> watchFavorites();

  Future<void> addFavorite(LessonRemoteModel lesson);

  Future<void> removeFavorite(int lessonId);
}

class LessonsLocalDataSourceImpl implements LessonsLocalDataSource {
  const LessonsLocalDataSourceImpl(this._database);

  final AppDatabase _database;

  @override
  Stream<List<FavoriteLesson>> watchFavorites() => _database.watchFavorites();

  @override
  Future<void> addFavorite(LessonRemoteModel lesson) {
    return _database.upsertFavorite(
      FavoriteLessonsCompanion.insert(
        id: Value(lesson.id),
        title: lesson.title,
        description: lesson.body,
        savedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<void> removeFavorite(int lessonId) {
    return _database.removeFavorite(lessonId);
  }
}
