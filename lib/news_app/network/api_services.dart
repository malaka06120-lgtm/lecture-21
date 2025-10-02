import'package:dio/dio.dart';
import 'package:news_app/news_app/model/article.dart';
class ApiServices {
  Dio dio = Dio();
  
  Future<List<Article>> getNews(String category) async{
    Response response = await dio.get("https://newsapi.org/v2/top-headlines?country=us&$category&apiKey=1b75b6a9771d4bd18dabf770c0d2ff8d");
    Map<String,dynamic>json = response.data;
    List<Article> articles = [];
    for(var item in json["articles"]){
      articles.add(
                  Article(title: item["title"], description: item["description"], url: item["url"], urlToImage: item["urlToImage"])

      );

    }
    return articles;
  }
}