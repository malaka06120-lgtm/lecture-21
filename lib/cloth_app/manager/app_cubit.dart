import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cloth_app/manager/app_state.dart';
import 'package:news_app/cloth_app/model/cloth_model.dart';
import 'package:news_app/cloth_app/network/api_services.dart';
class ClothCubit extends Cubit<ClothState> {
  ApiServicess apiServices = ApiServicess();

  ClothCubit(this.apiServices) : super(InitialState());

   getcloth() async {
    emit(LoadingState());
    try {
      final cloth = await apiServices.getcloth();
      emit(SuccessState(cloth.cast<ClothModel>()));
    } catch (e) {
      emit(ErrorState('Failed to load cloth app: $e'));
    }
  }
}