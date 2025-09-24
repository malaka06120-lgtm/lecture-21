import 'package:flutter/material.dart';
import 'package:news_app/model/article.dart';
import 'package:news_app/styles.dart' show AppStyles;
class ArticleItem extends StatelessWidget {
  const ArticleItem({super.key, required this.article});
final Article article;
  @override
  Widget build(BuildContext context) {
    return  Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.only(
                    topRight:Radius.circular(30) ,
                    topLeft: Radius.circular(30)),
                  child: Image.network(
                    fit: BoxFit.fill,
                    article.urlToImage??"https://blueprintsportingnews.com/wp-content/uploads/2025/01/logo27-1000x1000-1.png",width: double.infinity,height:200 ,)),
                
                   Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    article.title,style: AppStyles.textstyle30.copyWith(color: Colors.black),),
                
                 
                 Text(
                    maxLines:1,
                    overflow: TextOverflow.ellipsis,
                    article.description?? "No Description",style: AppStyles.textstyle30.copyWith(color: Colors.grey,fontSize: 20),),
                
              ],
            ),
          );;
  }
}