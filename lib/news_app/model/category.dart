// ignore_for_file: empty_constructor_bodies

class Category {
  final String name;
  final String image;
  const Category({required this.name,required this.image,} );
}
//images\logo27-1000x1000-1.png
List<Category> newsCategory = [
  Category(name: "general", image:"images\1429038.jpg"),
  Category(name: "sport", image:"images\1429038.jpg"),
  Category(name: "health", image:"images\1429038.jpg"),
  Category(name: "business", image:"images\1429038.jpg"),
];