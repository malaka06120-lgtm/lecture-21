import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ArticleShimmer extends StatelessWidget {
  const ArticleShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            period: const Duration(seconds: 2), 
            child: Container(
              width: double.infinity,
              height: 200,
              color: Colors.grey[300]!,
            ),
          ),
          const SizedBox(height: 8),

          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            period: const Duration(seconds: 2),
            child: Container(
              width: double.infinity,
              height: 20,
              color: Colors.grey[300]!,
            ),
          ),
          const SizedBox(height: 4),

          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            period: const Duration(seconds: 2),
            child: Container(
              width: 200,
              height: 20,
              color: Colors.grey[300]!,
            ),
          ),
        ],
      ),
    );
  }
}
