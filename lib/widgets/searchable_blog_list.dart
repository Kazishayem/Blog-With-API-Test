import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/blog_bloc.dart';
import '../bloc/blog_event.dart';
import '../bloc/blog_state.dart';
import '../Models/blog.dart';
import '../widgets/blog_list_item.dart';

class SearchableBlogList extends StatefulWidget {
  const SearchableBlogList({super.key});

  @override
  State<SearchableBlogList> createState() => _SearchableBlogListState();
}

class _SearchableBlogListState extends State<SearchableBlogList> {
  final TextEditingController _searchController = TextEditingController();
  List<Blog> _filteredBlogs = [];
  List<Blog> _allBlogs = [];

  @override
  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterBlogs);
  }

  void _filterBlogs() {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() {
        _filteredBlogs = _allBlogs;
      });
    } else {
      setState(() {
        _filteredBlogs = _allBlogs.where((blog) {
          return blog.title.toLowerCase().contains(query) ||
              blog.img.toLowerCase().contains(query) ||
              blog.short.toLowerCase().contains(query);
        }).toList();
      });
    }
  }

  void _updateBlogs(List<Blog> blogs) {
    setState(() {
      _allBlogs = blogs;
      _filteredBlogs = blogs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BlogBloc, BlogState>(
      listener: (context, state) {
        if (state is BlogSuccess) {
          _updateBlogs(state.blogs);
        }
      },
      child: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: BlocBuilder<BlogBloc, BlogState>(
              builder: (context, state) {
                if (state is BlogLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is BlogSuccess) {
                  return _buildBlogList();
                } else if (state is BlogError) {
                  return _buildErrorWidget(state.message);
                } else {
                  return const Center(child: Text('No Blog loaded'));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search title, capitals, or descriptions...',
          prefixIcon: const Icon(Icons.search),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 16.0,
          ),
        ),
      ),
    );
  }

  Widget _buildBlogList() {
    if (_filteredBlogs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No blogs found',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search terms',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<BlogBloc>().add(const RefreshBlogs());
      },
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: _filteredBlogs.length,
        itemBuilder: (context, index) {
          final country = _filteredBlogs[index];
          return BlogListItem(blog: country);
        },
      ),
    );
  }

  Widget _buildErrorWidget(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
          const SizedBox(height: 16),
          Text(
            'Error loading blogs',
            style: TextStyle(fontSize: 18, color: Colors.red[600]),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<BlogBloc>().add(const FetchBlogs());
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
