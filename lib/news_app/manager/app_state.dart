import 'package:news_app/news_app/model/article.dart';

abstract class AppState {}
class InitialState extends AppState{}
class LoadingState extends AppState{}
class SuccessState extends AppState{
 final List<Article> articles;

  SuccessState({required this.articles});
}
class ErrorState extends AppState{
  final String message;

  ErrorState({required this.message});
}
