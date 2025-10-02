import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cloth_app/manager/app_cubit.dart';
import 'package:news_app/cloth_app/manager/app_state.dart';
import 'package:news_app/cloth_app/widgets/cloth_card.dart';


class ClothListview extends StatelessWidget {
  const ClothListview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClothCubit, ClothState>(
      builder: (context, state) {
        if (state is LoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ErrorState) {
          return Center(child: Text(state.message));
        } else if (state is SuccessState) {
          final cloth = state.cloth;
          if (cloth.isEmpty) {
            return const Center(child: Text('No cloth found'));
          }
          return ClothCard(cloth: cloth,);
        }
        return const Center(child: Text('Start getting cloth'));
      },
    );
  }
}