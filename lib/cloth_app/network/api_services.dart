import'package:dio/dio.dart';
import 'package:news_app/cloth_app/model/cloth_model.dart';
class ApiServicess {
  Dio dio = Dio();
  Future<List<ClothModel>> getcloth() async{
    
    Response response = await dio.get("https://api.escuelajs.co/api/v1/products");
   List json = response.data;
    List<ClothModel> cloth = [];
   for(var item in json){
      cloth.add(
        ClothModel(title: item["title"], price: item["price"], image: item["category"]['image'])
      );

    }
      return cloth;
    
     
    
  }
}