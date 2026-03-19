import '../../domain/entities/lesson.dart';

class LessonRemoteModel {
  const LessonRemoteModel({
    required this.id,
    required this.title,
    required this.body,
  });

  final int id;
  final String title;
  final String body;

  factory LessonRemoteModel.fromJson(Map<String, dynamic> json) {
    return LessonRemoteModel(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  Lesson toEntity({required bool isFavorite}) {
    return Lesson(
      id: id,
      title: title,
      description: body,
      isFavorite: isFavorite,
    );
  }
}
