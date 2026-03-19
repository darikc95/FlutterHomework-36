import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../models/lesson_remote_model.dart';

abstract class LessonsRemoteDataSource {
  Future<List<LessonRemoteModel>> fetchLessons();
}

class LessonsRemoteDataSourceImpl implements LessonsRemoteDataSource {
  const LessonsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<LessonRemoteModel>> fetchLessons() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${ApiConstants.baseUrl}${ApiConstants.lessonsEndpoint}',
      queryParameters: {'limit': 8},
    );

    final data = response.data?['posts'];

    return (data is List ? data : const [])
        .whereType<Map<String, dynamic>>()
        .map(LessonRemoteModel.fromJson)
        .toList();
  }
}
