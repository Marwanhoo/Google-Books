


import 'package:google_books/model/post_model.dart';
import 'package:google_books/services/api_service.dart';

class PostRepository {
  final ApiService apiService;

  PostRepository(this.apiService);

  Future<List<Post>> getPosts() async {
    List<dynamic> data = await apiService.fetchPosts();
    return data.map<Post>((json) => Post.fromJson(json)).toList();
  }
}
