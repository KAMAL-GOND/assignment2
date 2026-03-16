import 'package:assignment/models/post_model.dart';
import 'package:assignment/services/mock_data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final postRepositoryProvider = Provider<PostRepository>((ref) {
  return PostRepository();
});

class PostRepository {
  static const int postsPerPage = 10;
  
  Future<List<PostModel>> fetchPosts({int page = 0}) async {
    // Generate new posts offset by page * postsPerPage if this were a real API
    // Here we just generate 10 new random mock posts
    return MockDataService.generateMockPosts(postsPerPage, page: page);
  }
}
