import'package:dio/dio.dart';
import 'package:news_app/coins_app/model/coins_model.dart';
class ApiServices {
  Dio dio = Dio();
  Future<List<CoinsModel>> getCoins() async{
    try {
    Response response = await dio.get("https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&ids=bitcoin,ethereum,tether,ripple,binancecoin,solana,usd-coin,staked-ether&order=market_cap_desc&per_page=100&page=1&sparkline=false&price_change_percentage=24h");
    List<dynamic> json = response.data;
   List<CoinsModel> coins = json.map((item) => CoinsModel.fromJson(item)).toList();
      return coins;
    } catch (e) {
      print('Error fetching coins: $e');
      return [];
    }
  }
}