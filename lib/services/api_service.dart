import 'package:dio/dio.dart';

import '../models/article_model.dart';

class ApiService {
  static const String baseUrl =
      'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';

  Future<List<ArticleModel>> getArticles() async {
    try {
      final response = await Dio().get(baseUrl);

      final List articles = response.data['results'];

      return articles.map((e) => ArticleModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Failed to load articles');
    }
  }
}
