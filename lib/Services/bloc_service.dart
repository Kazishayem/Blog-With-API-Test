import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/blog.dart';

class BlogService {
  static const String _baseUrl = 'https://basic-blog.teamrabbil.com/api/';
  static const String _blogListEndpoint = 'post-newest';
  // static String postDetails(int id) => 'post-list/$id';

  Future<List<Blog>> getblogs() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl$_blogListEndpoint'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Blog.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load Blogs: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load Blogs: $e');
    }
  }
}
