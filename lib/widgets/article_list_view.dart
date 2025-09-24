import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/manager/app_cubit.dart';
import 'package:news_app/manager/app_state.dart';
import 'package:news_app/model/article.dart';
import 'package:news_app/network/api_services.dart';
import 'package:news_app/widgets/article_item1.dart';
class ArticleListView extends StatelessWidget {
  const ArticleListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit,AppState>(builder: (context,state){
    if(state is SuccessState){
        return SliverList.builder(itemBuilder: (context,index){
          return ArticleItem(article: Article(title: "", description: null, url: "", urlToImage: "images\logo27-1000x1000-1.png"));
        },itemCount: 5,);
      }
      else if (state is ErrorState){
        return SliverToBoxAdapter(child: Text("Error"));
      }
      return SliverToBoxAdapter(child: const Center(child: CircularProgressIndicator(),));
    });
  }
}