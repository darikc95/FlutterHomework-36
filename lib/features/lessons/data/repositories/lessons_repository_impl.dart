import 'dart:async';

import '../../domain/entities/lesson.dart';
import '../../domain/repositories/lessons_repository.dart';
import '../datasources/lessons_local_data_source.dart';
import '../datasources/lessons_remote_data_source.dart';
import '../models/lesson_remote_model.dart';

class LessonsRepositoryImpl implements LessonsRepository {
  LessonsRepositoryImpl({
    required LessonsRemoteDataSource remoteDataSource,
    required LessonsLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final LessonsRemoteDataSource _remoteDataSource;
  final LessonsLocalDataSource _localDataSource;

  List<LessonRemoteModel> _cachedRemoteLessons = const [];
  Set<int> _favoriteIds = const {};
  final StreamController<List<Lesson>> _lessonsController =
      StreamController<List<Lesson>>.broadcast();
  StreamSubscription<List<dynamic>>? _favoritesSubscription;

  @override
  Stream<List<Lesson>> watchLessons() {
    _favoritesSubscription ??= _localDataSource.watchFavorites().listen((favorites) {
      _favoriteIds = favorites.map((item) => item.id).toSet();
      _emitLessons();
    });

    _emitLessons();
    return _lessonsController.stream;
  }

  @override
  Future<void> refreshLessons() async {
    _cachedRemoteLessons = await _remoteDataSource.fetchLessons();
    _emitLessons();
  }

  @override
  Future<void> toggleFavorite(Lesson lesson) async {
    if (lesson.isFavorite) {
      await _localDataSource.removeFavorite(lesson.id);
      return;
    }

    final target = _cachedRemoteLessons.firstWhere(
      (item) => item.id == lesson.id,
      orElse: () => LessonRemoteModel(
        id: lesson.id,
        title: lesson.title,
        body: lesson.description,
      ),
    );

    await _localDataSource.addFavorite(target);
  }

  void _emitLessons() {
    final lessons = _cachedRemoteLessons
        .map((lesson) => lesson.toEntity(isFavorite: _favoriteIds.contains(lesson.id)))
        .toList();

    if (!_lessonsController.isClosed) {
      _lessonsController.add(lessons);
    }
  }
}
