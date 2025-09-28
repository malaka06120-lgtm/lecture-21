import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/manager/app_state.dart';
import 'package:news_app/model/article.dart';
import 'package:news_app/model/category.dart';
import 'package:news_app/network/api_services.dart';

class AppCubit extends Cubit<AppState>{
  ApiServices apiServices = ApiServices();
  List<Article> newArticle=[];
  AppCubit():super(initialState());
  getArticle(String name)async{
    emit(loadingState());
    try {
  newArticle = await apiServices.getNews(name);
  emit(SuccessState(articles: newArticle));
}  catch (e) {
  emit(ErrorState(message:e.toString() ));
  // TODO
}
  }
}