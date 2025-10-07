import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:google_books/core/api.dart';
import 'package:http/http.dart' as http;


class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<dynamic>> fetchPosts() async {
    dynamic response = await Api().getRequest(
      baseUrl: baseUrl,
      path: '/posts',
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
    );
    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception('Failed to fetch posts');
    }
  }
}



/*
class ApiService {
  Future<List<dynamic>> fetchPosts() async {
    final response = await http.get(
        Uri.parse(
          'https://jsonplaceholder.typicode.com/posts',
        ),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        });
    if (response.statusCode == 200) {
      print(response.body);
      return jsonDecode(response.body);
    } else {
      print(response.statusCode);
      print(response.body);
      throw Exception('Failed to fetch posts');
    }
  }
}

 */

/*
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.options.baseUrl = 'https://jsonplaceholder.typicode.com';
    _dio.options.connectTimeout = const Duration(seconds: 10); // Timeout for requests
    _dio.options.receiveTimeout = const Duration(seconds: 10); // Timeout for responses
  }

  Future<List<dynamic>> fetchPosts() async {
    try {
      final response = await _dio.get('/posts');
      return response.data;
    } catch (e) {
      throw Exception('Failed to fetch posts: $e');
    }
  }
}

 */
