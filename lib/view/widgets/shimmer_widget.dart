import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

Widget buildShimmer() {
  return Shimmer.fromColors(
    baseColor: const Color.fromARGB(255, 236, 230, 230),
    highlightColor: Colors.grey.shade100,
    child: Column(
      children: [
        Container(
          height: 30,
          width: 200,
          color: Colors.white,
        ),
        const SizedBox(height: 20),
        Container(
          height: 80,
          width: 80,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          height: 40,
          width: 100,
          color: Colors.white,
        ),
        const SizedBox(height: 10),
        Container(
          height: 20,
          width: 150,
          color: Colors.white,
        ),
      ],
    ),
  );
}
