import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/coins_app/manager/app_cubit.dart';
import 'package:news_app/coins_app/manager/app_state.dart';
import 'package:news_app/coins_app/widgets/card_item.dart';

class CardListview extends StatelessWidget {
  const CardListview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoinsCubit, CoinsState>(
      builder: (context, state) {
        if (state is LoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ErrorState) {
          return Center(child: Text(state.message));
        } else if (state is SuccessState) {
          final coins = state.coins;
          if (coins.isEmpty) {
            return const Center(child: Text('No coins found'));
          }
          return CardItem(coins: coins);
        }
        return const Center(child: Text('Start by fetching coins'));
      },
    );
  }
}