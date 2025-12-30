import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category_model.dart';
import '../models/news_model.dart';

class ViewModelClass{
  static Future<NewsModal> fetchNews({required String actName}) async {
    String url =
        "https://newsapi.org/v2/top-headlines?sources=$actName&apiKey=34efb99f9bc1473ab807ca9207c6ab5b";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      print(response.body);
      return NewsModal.fromJson(body);
    } else {
      throw Exception('error');
    }
  }


  static Future<CategoryModel> fetchCatNews(String category) async {
    String url =
        "https://newsapi.org/v2/everything?q=$category&apiKey=34efb99f9bc1473ab807ca9207c6ab5b";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      print(response.body);
      return CategoryModel.fromJson(body);
    } else {
      throw Exception('error');
    }
  }
}