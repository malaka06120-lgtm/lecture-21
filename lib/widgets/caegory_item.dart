

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/manager/app_cubit.dart';
import 'package:news_app/model/category.dart';
import 'package:news_app/styles.dart' show AppStyles;

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.x});
  final Category x;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<AppCubit>().getArticle(x.name);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(x.image),
              backgroundColor: Colors.transparent,
            ),
            const SizedBox(height: 8),
            Text(
              x.name,
              style: AppStyles.textstyle30,
            ),
          ],
        ),
      ),
    );
  }
}
