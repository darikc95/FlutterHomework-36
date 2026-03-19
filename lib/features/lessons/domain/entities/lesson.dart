import 'package:equatable/equatable.dart';

class Lesson extends Equatable {
  const Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.isFavorite,
  });

  final int id;
  final String title;
  final String description;
  final bool isFavorite;

  Lesson copyWith({
    int? id,
    String? title,
    String? description,
    bool? isFavorite,
  }) {
    return Lesson(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [id, title, description, isFavorite];
}
