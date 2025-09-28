import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/manager/app_cubit.dart';
import 'package:news_app/model/category.dart';
import 'package:news_app/screens/homescreen.dart';
void main(List<String> args) {
  runApp(newsApp());
}
class newsApp extends StatelessWidget {
  const newsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=>AppCubit()..getArticle("general"),
    child: const MaterialApp(
      home: Homescreen(

      ),
    ),);
  }
}