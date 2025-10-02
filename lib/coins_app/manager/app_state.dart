import 'package:news_app/coins_app/model/coins_model.dart';

abstract class CoinsState {}

class InitialState extends CoinsState {}

class LoadingState extends CoinsState {}

class SuccessState extends CoinsState {
  final List<CoinsModel> coins;

  SuccessState(this.coins);
}

class ErrorState extends CoinsState {
  final String message;

  ErrorState(this.message);
}