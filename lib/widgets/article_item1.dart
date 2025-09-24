/*import 'package:flutter/material.dart';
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
          );
  }
}*/



import 'package:flutter/material.dart';
import 'package:news_app/model/article.dart';
import 'package:news_app/styles.dart' show AppStyles;

class ArticleItem extends StatelessWidget {
  const ArticleItem({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    // fallback image
    final String imageUrl = (article.urlToImage != null &&
            article.urlToImage!.isNotEmpty &&
            article.urlToImage!.startsWith("http"))
        ? article.urlToImage!
        : "https://blueprintsportingnews.com/wp-content/uploads/2025/01/logo27-1000x1000-1.png";

    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(30),
              topLeft: Radius.circular(30),
            ),
            child: Image.network(
              imageUrl,
              width: double.infinity,
              height: 200,
              fit: BoxFit.fill,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  "images/logo27-1000x1000-1.png",
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.fill,
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Text(
            article.title ?? "No Title",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.textstyle30.copyWith(color: Colors.black),
          ),
          const SizedBox(height: 4),
          Text(
            article.description ?? "No Description",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.textstyle30.copyWith(
              color: Colors.grey,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
