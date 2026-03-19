// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FavoriteLessonsTable extends FavoriteLessons
    with TableInfo<$FavoriteLessonsTable, FavoriteLesson> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteLessonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _savedAtMeta =
      const VerificationMeta('savedAt');
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
      'saved_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, title, description, savedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_lessons';
  @override
  VerificationContext validateIntegrity(Insertable<FavoriteLesson> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(_savedAtMeta,
          savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta));
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FavoriteLesson map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteLesson(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      savedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}saved_at'])!,
    );
  }

  @override
  $FavoriteLessonsTable createAlias(String alias) {
    return $FavoriteLessonsTable(attachedDatabase, alias);
  }
}

class FavoriteLesson extends DataClass implements Insertable<FavoriteLesson> {
  final int id;
  final String title;
  final String description;
  final DateTime savedAt;
  const FavoriteLesson(
      {required this.id,
      required this.title,
      required this.description,
      required this.savedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  FavoriteLessonsCompanion toCompanion(bool nullToAbsent) {
    return FavoriteLessonsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      savedAt: Value(savedAt),
    );
  }

  factory FavoriteLesson.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteLesson(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  FavoriteLesson copyWith(
          {int? id, String? title, String? description, DateTime? savedAt}) =>
      FavoriteLesson(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        savedAt: savedAt ?? this.savedAt,
      );
  FavoriteLesson copyWithCompanion(FavoriteLessonsCompanion data) {
    return FavoriteLesson(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteLesson(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, description, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteLesson &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.savedAt == this.savedAt);
}

class FavoriteLessonsCompanion extends UpdateCompanion<FavoriteLesson> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<DateTime> savedAt;
  const FavoriteLessonsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.savedAt = const Value.absent(),
  });
  FavoriteLessonsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String description,
    required DateTime savedAt,
  })  : title = Value(title),
        description = Value(description),
        savedAt = Value(savedAt);
  static Insertable<FavoriteLesson> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<DateTime>? savedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (savedAt != null) 'saved_at': savedAt,
    });
  }

  FavoriteLessonsCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<String>? description,
      Value<DateTime>? savedAt}) {
    return FavoriteLessonsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      savedAt: savedAt ?? this.savedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteLessonsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FavoriteLessonsTable favoriteLessons =
      $FavoriteLessonsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [favoriteLessons];
}

typedef $$FavoriteLessonsTableCreateCompanionBuilder = FavoriteLessonsCompanion
    Function({
  Value<int> id,
  required String title,
  required String description,
  required DateTime savedAt,
});
typedef $$FavoriteLessonsTableUpdateCompanionBuilder = FavoriteLessonsCompanion
    Function({
  Value<int> id,
  Value<String> title,
  Value<String> description,
  Value<DateTime> savedAt,
});

class $$FavoriteLessonsTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteLessonsTable> {
  $$FavoriteLessonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
      column: $table.savedAt, builder: (column) => ColumnFilters(column));
}

class $$FavoriteLessonsTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteLessonsTable> {
  $$FavoriteLessonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
      column: $table.savedAt, builder: (column) => ColumnOrderings(column));
}

class $$FavoriteLessonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteLessonsTable> {
  $$FavoriteLessonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$FavoriteLessonsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FavoriteLessonsTable,
    FavoriteLesson,
    $$FavoriteLessonsTableFilterComposer,
    $$FavoriteLessonsTableOrderingComposer,
    $$FavoriteLessonsTableAnnotationComposer,
    $$FavoriteLessonsTableCreateCompanionBuilder,
    $$FavoriteLessonsTableUpdateCompanionBuilder,
    (
      FavoriteLesson,
      BaseReferences<_$AppDatabase, $FavoriteLessonsTable, FavoriteLesson>
    ),
    FavoriteLesson,
    PrefetchHooks Function()> {
  $$FavoriteLessonsTableTableManager(
      _$AppDatabase db, $FavoriteLessonsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteLessonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteLessonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteLessonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<DateTime> savedAt = const Value.absent(),
          }) =>
              FavoriteLessonsCompanion(
            id: id,
            title: title,
            description: description,
            savedAt: savedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            required String description,
            required DateTime savedAt,
          }) =>
              FavoriteLessonsCompanion.insert(
            id: id,
            title: title,
            description: description,
            savedAt: savedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FavoriteLessonsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FavoriteLessonsTable,
    FavoriteLesson,
    $$FavoriteLessonsTableFilterComposer,
    $$FavoriteLessonsTableOrderingComposer,
    $$FavoriteLessonsTableAnnotationComposer,
    $$FavoriteLessonsTableCreateCompanionBuilder,
    $$FavoriteLessonsTableUpdateCompanionBuilder,
    (
      FavoriteLesson,
      BaseReferences<_$AppDatabase, $FavoriteLessonsTable, FavoriteLesson>
    ),
    FavoriteLesson,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FavoriteLessonsTableTableManager get favoriteLessons =>
      $$FavoriteLessonsTableTableManager(_db, _db.favoriteLessons);
}
