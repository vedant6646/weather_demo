// services/news_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_demo/Model/news_model.dart';

class NewsService {
  static const String _apiKey = '855826e4544d4c97840c0a90fee4171b';
  static const String _baseUrl = 'https://newsapi.org/v2';

  Future<List<NewsModel>> getNews({String query = ''}) async {
    final url = query.isEmpty
        ? '$_baseUrl/top-headlines?country=us&apiKey=$_apiKey'
        : '$_baseUrl/everything?q=$query&sortBy=publishedAt&apiKey=$_apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> articles = data['articles'];
      return articles.map((json) => NewsModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load news');
    }
  }
}