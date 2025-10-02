
class CoinsModel  {
  final String id;
  final String symbol;
  final String image;
  final String name;

  CoinsModel({required this.id, required this.symbol, required this.image, required this.name});
  
  
 factory CoinsModel.fromJson(Map<String, dynamic> json) {
    return CoinsModel(
      id: json['id'] ?? '',
      symbol: json['symbol'] ?? '',
      image: json['image'] ?? '',
      name: json['name'] ?? '',
    );
  }
}

