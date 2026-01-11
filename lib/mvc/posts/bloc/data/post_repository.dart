import '../../../core/dio_client.dart';
import 'post_model.dart';

class PostRepository {
  Future<List<Post>> getPosts() async {
    final response = await DioClient.dio.get('/posts');
    return (response.data as List).map((e) => Post.fromJson(e)).toList();
  }
}
