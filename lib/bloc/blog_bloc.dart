import 'package:flutter_bloc/flutter_bloc.dart';
import '../Services/bloc_service.dart';
import 'package:blog_api/bloc/blog_event.dart';
import 'package:blog_api/bloc/blog_state.dart';

class BlogBloc extends Bloc<BlogEvent, BlogState> {
  //api call
  final BlogService blogService;

  BlogBloc({required BlogService blogService})
    : blogService = blogService,
      super(BlogInitial()) {
    on<FetchBlogs>(_onFetchBlogs);
    on<RefreshBlogs>(_onRefreshBlogs);
  }

  Future<void> _onFetchBlogs(FetchBlogs event, Emitter<BlogState> emit) async {
    // placeholder implementation to satisfy non-nullable Future<void>
    emit(BlogLoading());
    try {
      final countries = await blogService.getblogs();
      emit(BlogSuccess(countries));
    } catch (e) {
      emit(BlogError(e.toString()));
    }
  }

  Future<void> _onRefreshBlogs(
    RefreshBlogs event,
    Emitter<BlogState> emit,
  ) async {
    try {
      final countries = await blogService.getblogs();
      emit(BlogSuccess(countries));
    } catch (e) {
      emit(BlogError(e.toString()));
    }
  }
}
