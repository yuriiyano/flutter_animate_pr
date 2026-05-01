import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:stx_animations/styles/index.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.data,
    required this.showTitleDelay,
    required this.showDescriptionDelay,
    required this.showTitleDuration,
    required this.showDescriptionDuration,
  });

  final RecipeCardData data;

  final Duration showTitleDuration;
  final Duration showTitleDelay;

  final Duration showDescriptionDuration;
  final Duration showDescriptionDelay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color.fromARGB(147, 158, 158, 158),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 12,
        children: [
          Image.asset(
            data.imagePath,
            width: 135,
            height: 135,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Row(
                      spacing: 24,
                      children: [
                        Text(
                          '${data.grams.toInt()}g',
                          style: const TextStyle(
                            fontFamily: FontFamily.poppins,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.yellow,
                          ),
                        ),
                        Text(
                          '${data.calories.toInt()} cal',
                          style: const TextStyle(
                            fontFamily: FontFamily.poppins,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.yellow,
                          ),
                        ),
                      ],
                    )
                    .animate(delay: showDescriptionDelay)
                    .scale(
                      duration: showDescriptionDuration,
                      alignment: Alignment.bottomCenter,
                    ),
                Text(
                      data.title,
                      style: const TextStyle(
                        fontFamily: FontFamily.poppins,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    )
                    .animate(delay: showTitleDelay)
                    .fadeIn(duration: showTitleDuration)
                    .moveX(begin: 30),
                Text(
                      data.description,
                      style: const TextStyle(
                        fontFamily: FontFamily.poppins,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    )
                    .animate(delay: showDescriptionDelay)
                    .scale(
                      duration: showDescriptionDuration,
                      alignment: Alignment.topCenter,
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RecipeCardData {
  final String title;
  final String imagePath;
  final String description;
  final double grams;
  final double calories;

  const RecipeCardData({
    required this.title,
    required this.imagePath,
    required this.description,
    required this.grams,
    required this.calories,
  });
}
