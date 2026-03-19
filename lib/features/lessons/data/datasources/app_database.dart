import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class FavoriteLessons extends Table {
  IntColumn get id => integer()();

  TextColumn get title => text()();

  TextColumn get description => text()();

  DateTimeColumn get savedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [FavoriteLessons])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Stream<List<FavoriteLesson>> watchFavorites() {
    return select(favoriteLessons).watch();
  }

  Future<void> upsertFavorite(FavoriteLessonsCompanion lesson) {
    return into(favoriteLessons).insertOnConflictUpdate(lesson);
  }

  Future<void> removeFavorite(int id) {
    return (delete(favoriteLessons)..where((tbl) => tbl.id.equals(id))).go();
  }
}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'study_hub_db',
    native: DriftNativeOptions(
      databaseDirectory: () async {
        final directory = await getApplicationDocumentsDirectory();
        final dbDirectory = Directory(p.join(directory.path, 'databases'));
        if (!dbDirectory.existsSync()) {
          await dbDirectory.create(recursive: true);
        }
        return dbDirectory;
      },
    ),
  );
}
