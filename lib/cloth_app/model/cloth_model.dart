class ClothModel {
  final String title;
  final dynamic price;
  final String image;

  ClothModel({required this.title, required this.price, required this.image});

   factory ClothModel.fromJson(Map<String, dynamic> json) {
    return ClothModel(
      title: json['title'],
      price: json['price'] ,
      image: json["category"]['image'] ?? '',
     
    );
}
}