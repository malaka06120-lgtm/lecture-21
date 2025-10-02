import 'package:news_app/cloth_app/model/cloth_model.dart';

abstract class ClothState {}

class InitialState extends ClothState {}

class LoadingState extends ClothState {}

class SuccessState extends ClothState {
  final List<ClothModel> cloth;

  SuccessState(this.cloth);
}

class ErrorState extends ClothState {
  final String message;

  ErrorState(this.message);
}