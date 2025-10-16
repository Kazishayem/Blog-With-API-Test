import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/blog_bloc.dart';
import '../bloc/blog_event.dart';
import '../Services/bloc_service.dart';
import '../widgets/searchable_blog_list.dart';

class BlogListScreen extends StatelessWidget {
  const BlogListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BlogBloc(blogService: BlogService())..add(const FetchBlogs()),
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: const Text(
            'Blogs of the World',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: Colors.blue[600],
          elevation: 0,
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh, color: Colors.white),
              onPressed: () {
                context.read<BlogBloc>().add(const RefreshBlogs());
              },
              tooltip: 'Refresh Blogs',
            ),
          ],
        ),
        body: const SafeArea(child: SearchableBlogList()),
      ),
    );
  }
}
