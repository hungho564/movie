import 'dart:convert';
import 'package:http/http.dart' as http;
import '../movie.dart';

class MovieApi {
  static const String _apiKey = '393a9e2e178e7fddda5b1e64c6aac892';
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  static Future<List<Movie>> fetchNowPlayingMovies() async {
    final url =
        '$_baseUrl/movie/now_playing?api_key=$_apiKey&language=vi-VN&page=1';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];
      return results.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }



  static Future<String?> fetchTrailerKey(int movieId) async {
    final url = '$_baseUrl/movie/$movieId/videos?api_key=$_apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['results'];

      for (var item in list) {
        if (item['site'] == 'YouTube' && item['type'] == 'Trailer') {
          return item['key'];
        }
      }
    }
    return null;
  }
}
