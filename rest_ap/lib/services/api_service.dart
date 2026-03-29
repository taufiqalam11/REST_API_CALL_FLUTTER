import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  static const String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  // 🔹 READ
  Future<List<Post>> getPosts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load data");
    }
  }

  // 🔹 CREATE
  Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      body: jsonEncode(post.toJson()),
      headers: {"Content-Type": "application/json"},
    );

    return Post.fromJson(jsonDecode(response.body));
  }

  // 🔹 UPDATE
  Future<Post> updatePost(int id, Post post) async {
    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      body: jsonEncode(post.toJson()),
      headers: {"Content-Type": "application/json"},
    );

    return Post.fromJson(jsonDecode(response.body));
  }

  // 🔹 DELETE
  Future<void> deletePost(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}