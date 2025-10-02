import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cloth_app/manager/app_cubit.dart';
import 'package:news_app/cloth_app/network/api_services.dart';
import 'package:news_app/cloth_app/widgets/cloth_list_view.dart';
class ClothHomescreen extends StatelessWidget {
  const ClothHomescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ClothCubit(ApiServicess())..getcloth(), 
      child: Scaffold(
      appBar: AppBar(
        title:  Text('Clothing Store'),
      ),
      body: ClothListview(),

      )
      );
  }
}