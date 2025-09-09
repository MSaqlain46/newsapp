import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:second/modal/category_news_model.dart';
import '../modal/news_channel_headlines.dart';

class NewsRepository{
  static const String _apiKey=
      '842acd4d43bd4edda5bb0d19cb211053';
  //https://newsapi.org/v2/top-headlines?sources=ary-news&apiKey=842acd4d43bd4edda5bb0d19cb211053
  Future<NewsChannelHeadlines> fetchNewsHeadLinesApi(
      String newsChannel) async{
    final String url='https://newsapi.org/v2/top-headlines?sources=$newsChannel&apiKey=$_apiKey';
    final response=await http.get(Uri.parse(url));
    if(kDebugMode){
      print(response.body);
    }
    if(response.statusCode==200){
      return NewsChannelHeadlines.fromJson(jsonDecode(response.body));
    }else {
      throw Exception('error');
    }
  }
  Future<CategoryNewsModel> fetchCategoriesNewsApi(String category)
  async{
    final String url = 'https://newsapi.org/v2/everything?q=${category}&apiKey=842acd4d43bd4edda5bb0d19cb211053';
    final response = await http.get(Uri.parse(url));
    if(response.statusCode==200){
      return CategoryNewsModel.fromJson(jsonDecode(response.body));
    }
    else{
      throw Exception('Failed to load category');
    }
  }

}