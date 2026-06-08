import 'package:http/http.dart' as http;
import 'package:api_app/models/post.dart';

class RemoteService {
  /// Fetches a list of posts from the JSONPlaceholder API.
  /// Returns null if the request fails or the status code is not 200.
  Future<List<Post>?> getPosts() async {
    final client = http.Client();
    try {
      final uri = Uri.parse('https://jsonplaceholder.typicode.com/posts');
      final response = await client.get(uri);
      if (response.statusCode == 200) {
        return postFromJson(response.body);
      }
      return null;
    } catch (e) {
      // Network or parsing error — return null so the UI can handle it
      return null;
    } finally {
      client.close();
    }
  }
}
