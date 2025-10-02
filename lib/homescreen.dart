import 'package:flutter/material.dart';
import 'package:news_app/cloth_app/screens/cloth_homescreen.dart';
import 'package:news_app/coins_app/screens/homescreen.dart';
import 'package:news_app/news_app/screens/homescreen.dart';


class PrimaryHomescreen extends StatelessWidget {
  const PrimaryHomescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NewsHomescreen()),
                );
              },
              borderRadius: BorderRadius.circular(12.0),
              child: Container(
                height: 120,
                margin: const EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                  color: Colors.blue.shade600,
                  borderRadius: BorderRadius.circular(12.0),
                 
                ),
                child: const Center(
                  child: Text(
                    'News App',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CoinsHomescreen()),
                );
              },
              borderRadius: BorderRadius.circular(12.0),
              child: Container(
                height: 120,
                margin: const EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                  color: Colors.green.shade600,
                  borderRadius: BorderRadius.circular(12.0),
                  
                ),
                child: const Center(
                  child: Text(
                    'Coins App',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ClothHomescreen()),
                );
              },
              borderRadius: BorderRadius.circular(12.0),
              child: Container(
                height: 120,
                margin: const EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                  color: Colors.blue.shade600,
                  borderRadius: BorderRadius.circular(12.0),
                  
                ),
                child: const Center(
                  child: Text(
                    'Cloth App',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}