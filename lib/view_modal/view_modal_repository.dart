import 'package:second/modal/category_news_model.dart';
import '../modal/news_channel_headlines.dart';
import '../repositories/news_repositories.dart';

class NewsViewModal{
final repo= NewsRepository();
Future<NewsChannelHeadlines> fetchNewsHeadLinesApi(String channelName)async{
  final response=await repo.fetchNewsHeadLinesApi(channelName);
  return response;
}
Future<CategoryNewsModel> fetchCategoryNewsModel(String category)
async{
  final response= await repo.fetchCategoriesNewsApi(category);
  return response;
}
}