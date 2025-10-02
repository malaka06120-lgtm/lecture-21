import 'package:flutter/material.dart';
import 'package:news_app/news_app/model/category.dart';
import 'package:news_app/news_app/widgets/caegory_item.dart';
class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context,index){
                          return CategoryItem(x: newsCategory[index]);
                },
                itemCount: newsCategory.length,
            ),
          ) ;
  }
}