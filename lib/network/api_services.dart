/*import'package:dio/dio.dart';
import 'package:news_app/model/article.dart';
class ApiServices {
  Dio dio = Dio();
  Future<List<Article>> getNews() async{
    Response response = await dio.get("https://newsapi.org/v2/top-headlines?country=us&apiKey=1b75b6a9771d4bd18dabf770c0d2ff8d");
    Map<String,dynamic>json = response.data;
    List<Article> articles = [];
    for(var item in json["articles"]){
      articles.add(
                  Article(title: item["title"], description: item["description"], url: item["url"], urlToImage: item["urlToImage"])

      );

    }
    return articles;
  }
}*/


import 'package:dio/dio.dart';
import 'dart:convert';
import 'package:news_app/model/article.dart';

class ApiServices {
  Dio dio = Dio();

  Future<List<Article>> getNews() async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&apiKey=1b75b6a9771d4bd18dabf770c0d2ff8d",
      );

      // لو الاستجابة String حوّلها
      Map<String, dynamic> json = response.data is String
          ? jsonDecode(response.data)
          : response.data;

      List<Article> articles = [];
      for (var item in json["articles"]) {
        articles.add(
          Article(
            title: item["title"] ?? "",
            description: item["description"] ?? "",
            url: item["url"] ?? "",
            urlToImage: (item["urlToImage"] != null &&
                    item["urlToImage"].toString().startsWith("http"))
                ? item["urlToImage"]
                : "", // fallback لو مش لينك صحيح
          ),
        );
      }
      return articles;
    } catch (e) {
      print("Error fetching news: $e");
      return [];
    }
  }
}
