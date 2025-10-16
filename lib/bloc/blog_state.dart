import 'package:equatable/equatable.dart';
import '../Models/blog.dart';

abstract class BlogState extends Equatable {
  const BlogState();
  List<Object?> get props => [];
}

class BlogInitial extends BlogState {}

class BlogLoading extends BlogState {}

class BlogSuccess extends BlogState {
  final List<Blog> blogs;

  const BlogSuccess(this.blogs);

  @override
  List<Object?> get props => [blogs];
}

class BlogError extends BlogState {
  final String message;

  const BlogError(this.message);

  @override
  List<Object?> get props => [message];
}
