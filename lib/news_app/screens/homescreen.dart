
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/news_app/manager/app_cubit.dart';
import 'package:news_app/news_app/network/api_services.dart';
import 'package:news_app/news_app/widgets/article_list_view.dart';
import 'package:news_app/news_app/widgets/category_list_view.dart';
import 'package:news_app/styles.dart';

class NewsHomescreen extends StatefulWidget {
  const NewsHomescreen({super.key});
  
  @override
  State<NewsHomescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<NewsHomescreen> {
   bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return  BlocProvider(create: (context)=>AppCubit(ApiServices())..getArticle("general"),
    child:Scaffold(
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
      ));
  }
}