import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:stx_animations/styles/index.dart';

class AnimatedTabBar extends StatelessWidget {
  const AnimatedTabBar({
    super.key,
    required this.tabCaptions,
    this.height = 60,
    this.tabBarStartAnimationDelay = const Duration(milliseconds: 300),
    this.cascadeDelayStep = const Duration(milliseconds: 50),
    this.itemAnimationDuration = const Duration(milliseconds: 200),
    // this.onAnimationComplete,
  });

  final List<String> tabCaptions;
  final double height;

  final Duration tabBarStartAnimationDelay;
  final Duration cascadeDelayStep;
  final Duration itemAnimationDuration;

  // final VoidCallback? onAnimationComplete;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tabCaptions.length,
        separatorBuilder: (context, index) => index != tabCaptions.length - 1
            ? const SizedBox(width: 20)
            : const SizedBox.shrink(),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemBuilder: (context, index) {
          final itemDelay =
              tabBarStartAnimationDelay +
              (index * cascadeDelayStep.inMilliseconds).ms;

          return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.amber, width: 2),
                  borderRadius: BorderRadius.circular(30),
                  color: const Color.fromARGB(76, 158, 158, 158),
                ),
                child: Align(
                  child: Text(
                    tabCaptions[index],
                    style: const TextStyle(
                      fontFamily: FontFamily.poppins,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
              .animate(
                // onComplete: onAnimationComplete != null
                //     ? (controller) => onAnimationComplete!()
                //     : null,
              )
              .moveX(
                begin: size.width,
                duration: itemAnimationDuration,
                delay: itemDelay,
                curve: Curves.easeOutQuad,
              );
        },
      ),
    );
  }
}
