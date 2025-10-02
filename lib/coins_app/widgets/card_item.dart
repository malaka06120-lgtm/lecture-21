import 'package:flutter/material.dart';
import 'package:news_app/coins_app/model/coins_model.dart';
class CardItem extends StatelessWidget {
  const CardItem({super.key, required this.coins});
  final List<CoinsModel> coins;
  @override
  
  Widget build(BuildContext context) {
    return ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: coins.length,
        itemBuilder: (context, index) {
          final coin = coins[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 4.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Coin image
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: NetworkImage(coin.image),
                        fit: BoxFit.cover,
                        onError: (exception, stackTrace) => const AssetImage('images\1429038.jpg'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Coin details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          coin.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'ID: ${coin.id}',
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          'Symbol: ${coin.symbol}',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });}
  }





