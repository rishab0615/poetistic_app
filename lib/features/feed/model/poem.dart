import 'package:flutter/foundation.dart';

@immutable
class Poem {
  const Poem({
    required this.id,
    required this.title,
    required this.author,
    required this.body,
    required this.readTime,
    required this.accentColor,
    this.isLiked = false,
  });

  final String id;
  final String title;
  final String author;
  final String body;
  final String readTime;
  final int accentColor;
  final bool isLiked;

  Poem copyWith({
    String? id,
    String? title,
    String? author,
    String? body,
    String? readTime,
    int? accentColor,
    bool? isLiked,
  }) {
    return Poem(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      body: body ?? this.body,
      readTime: readTime ?? this.readTime,
      accentColor: accentColor ?? this.accentColor,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
