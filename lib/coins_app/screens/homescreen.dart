import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/coins_app/manager/app_cubit.dart';
import 'package:news_app/coins_app/network/api_services.dart';
import 'package:news_app/coins_app/widgets/card_listview.dart';
class CoinsHomescreen extends StatelessWidget {
    const CoinsHomescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CoinsCubit(ApiServices())..getinfo(),
      child:Scaffold(
        appBar: AppBar(
        title: const Text('Coins'),
        backgroundColor: Colors.teal,
      ),
      body:CardListview()
      ));
    
  }
}