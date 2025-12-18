import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class ApiService {
  static const String apiKey = '11872c1c21b54460ac18fb5d2e817bbd';

  String _categoryToQuery(String category) {
    switch (category) {
      case 'business':
        return 'business OR economy OR finance';
      case 'technology':
        return 'technology OR gadgets OR startups';
      case 'sports':
        return 'sports OR cricket OR football';
      case 'health':
        return 'health OR medicine OR fitness';
      default:
        return 'latest india';
    }
  }

  Future<List<Article>> fetchNews({required String category}) async {
    final query = _categoryToQuery(category);

    final url =
        'https://newsapi.org/v2/everything?q=$query&language=en&pageSize=20&sortBy=publishedAt&apiKey=$apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['articles'];
      return articles.map((e) => Article.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load news');
    }
  }
}
