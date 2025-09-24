import 'dart:math';

import 'package:flutter/material.dart';
import 'package:news_app/model/category.dart';
import 'package:news_app/styles.dart';
import 'package:news_app/widgets/article_list_view.dart';
import 'package:news_app/widgets/caegory_item.dart';
import 'package:news_app/widgets/category_list_view.dart';
class Homescreen extends StatefulWidget {
  const Homescreen({super.key});
  
  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
   bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("News App",style: AppStyles.textstyle30,),
      ),
      body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: SizedBox(
                height: 10,
              ),
            ),
            SliverToBoxAdapter(child: CategoryListView()),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text("General News",style: AppStyles.textstyle30.copyWith(color: Colors.black),),
              ),
            ),
           
            ArticleListView() 
          ],
        ),
      );
  }
}