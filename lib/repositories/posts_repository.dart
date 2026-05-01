import 'package:injectable/injectable.dart';

import 'package:stx_animations/models/index.dart';
import 'package:stx_animations/services/http/index.dart';

@injectable
class PostsRepository {
  final HttpClient httpClient;

  PostsRepository(this.httpClient) {
    httpClient.registerType<Post>(Post.fromJson);
  }

  Future<List<Post>> getPosts() =>
      httpClient.get<List<Post>>('https://jsonplaceholder.typicode.com/posts');
}
