import 'package:equatable/equatable.dart';

class Blog extends Equatable {
  final int id;
  final String title;
  final String img;
  final String short;

  const Blog({
    required this.id,
    required this.title,
    required this.img,
    required this.short,
  });

  factory Blog.fromJson(Map<String, dynamic> json) {
    return Blog(
      id: json['id'] as int,
      title: json['title'] as String,
      img: json['img'] as String,
      short: json['short'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'img': img, 'short': short};
  }

  List<Object?> get props => [id, title, img, short];

  @override
  String toString() {
    return 'Blog(id: $id, title: $title, img: $img, short: $short)';
  }
}
