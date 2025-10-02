import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/coins_app/manager/app_state.dart';
import 'package:news_app/coins_app/network/api_services.dart';
class CoinsCubit extends Cubit<CoinsState> {
  ApiServices apiServices = ApiServices();

  CoinsCubit(this.apiServices) : super(InitialState());

   getinfo() async {
    emit(LoadingState());
    try {
      final coins = await apiServices.getCoins();
      emit(SuccessState(coins));
    } catch (e) {
      emit(ErrorState('Failed to load coins: $e'));
    }
  }
}