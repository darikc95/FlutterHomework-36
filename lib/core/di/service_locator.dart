import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/lessons/data/datasources/app_database.dart';
import '../../features/lessons/data/datasources/lessons_local_data_source.dart';
import '../../features/lessons/data/datasources/lessons_remote_data_source.dart';
import '../../features/lessons/data/repositories/lessons_repository_impl.dart';
import '../../features/lessons/domain/repositories/lessons_repository.dart';
import '../../features/lessons/domain/usecases/observe_lessons_use_case.dart';
import '../../features/lessons/domain/usecases/refresh_lessons_use_case.dart';
import '../../features/lessons/domain/usecases/toggle_favorite_use_case.dart';
import '../../features/lessons/presentation/view_models/lessons_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  getIt
    ..registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      ),
    )
    ..registerLazySingleton<AppDatabase>(AppDatabase.new)
    ..registerLazySingleton<LessonsRemoteDataSource>(
      () => LessonsRemoteDataSourceImpl(getIt<Dio>()),
    )
    ..registerLazySingleton<LessonsLocalDataSource>(
      () => LessonsLocalDataSourceImpl(getIt<AppDatabase>()),
    )
    ..registerLazySingleton<LessonsRepository>(
      () => LessonsRepositoryImpl(
        remoteDataSource: getIt<LessonsRemoteDataSource>(),
        localDataSource: getIt<LessonsLocalDataSource>(),
      ),
    )
    ..registerLazySingleton(
      () => ObserveLessonsUseCase(getIt<LessonsRepository>()),
    )
    ..registerLazySingleton(
      () => RefreshLessonsUseCase(getIt<LessonsRepository>()),
    )
    ..registerLazySingleton(
      () => ToggleFavoriteUseCase(getIt<LessonsRepository>()),
    )
    ..registerFactory(
      () => LessonsCubit(
        observeLessonsUseCase: getIt<ObserveLessonsUseCase>(),
        refreshLessonsUseCase: getIt<RefreshLessonsUseCase>(),
        toggleFavoriteUseCase: getIt<ToggleFavoriteUseCase>(),
      ),
    );
}
