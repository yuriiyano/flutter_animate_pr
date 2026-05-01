import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:stx_animations/styles/index.dart';

class PlateWidget extends StatelessWidget {
  const PlateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;

    final areaSize = Size(deviceWidth, deviceWidth * 1.1);

    final plateSize = deviceWidth * 0.8;
    final pepperSize = deviceWidth * 0.5;
    final defaultLeafSize = deviceWidth * 0.2;

    final defaultLeafImagePath = Assets.images.leaf.path;

    final animationStartPosition = Offset(
      areaSize.width / 2,
      areaSize.height / 2,
    );

    Widget animatedLeaf({
      required Offset animationEndPosition,
      double rotationStartAngle = 0.6,
      double rotationEndAngle = 0,
      String? imagePath,
      double? leafSize,
      bool pendulumAfterEffect = true,
    }) {
      final effectiveLeafSize = leafSize ?? defaultLeafSize;

      final animationStartPositionCorrected = Offset(
        animationStartPosition.dx - effectiveLeafSize / 2,
        animationStartPosition.dy - effectiveLeafSize / 2,
      );

      final shift = animationEndPosition - animationStartPositionCorrected;

      final initialDelay = 350.milliseconds;
      final leafTravelDuration = 600.milliseconds;
      final leafRotateDuration = 750.milliseconds;

      final leafWidget = Image.asset(
        imagePath ?? defaultLeafImagePath,
        width: effectiveLeafSize,
        height: effectiveLeafSize,
      );

      final leafWidgetWithRotation = leafWidget.animate().rotate(
        delay: initialDelay,
        duration: leafRotateDuration,
        curve: Curves.easeOutCubic,
        begin: rotationStartAngle,
        end: rotationEndAngle,
      );

      var effectiveLeafWidget = leafWidgetWithRotation;

      if (pendulumAfterEffect) {
        effectiveLeafWidget = leafWidgetWithRotation
            .then(delay: initialDelay + leafRotateDuration)
            .animate(
              onPlay: (controller) => controller.repeat(reverse: true),
            )
            .then()
            .rotate(
              begin: -0.05,
              end: 0.05,
              duration: 1400.ms,
              curve: Curves.easeInOutSine,
            );
      }

      return Positioned(
            left: animationStartPositionCorrected.dx,
            top: animationStartPositionCorrected.dy,
            child: effectiveLeafWidget,
          )
          .animate()
          .scale(duration: initialDelay)
          .then()
          .move(
            end: Offset(
              shift.dx,
              shift.dy,
            ),
            curve: Curves.decelerate,
            duration: leafTravelDuration,
          );
    }

    return Stack(
      children: [
        SizedBox.fromSize(
          size: areaSize,
        ),
        Positioned(
          right: -90,
          top: areaSize.height / 2 - pepperSize / 2,
          child: Assets.images.blackPeppers.image(
            width: pepperSize,
            height: pepperSize,
          ),
        ).animate().move(
          begin: const Offset(100, 30),
          curve: Curves.decelerate,
          duration: 600.milliseconds,
          delay: 350.milliseconds,
        ),
        animatedLeaf(
          animationEndPosition: Offset(0, areaSize.height - defaultLeafSize),
        ),
        animatedLeaf(
          animationEndPosition: Offset(
            60,
            areaSize.height - defaultLeafSize - 20,
          ),
          rotationStartAngle: 0,
          rotationEndAngle: 0.15,
          imagePath: Assets.images.leaf2.path,
        ),
        animatedLeaf(
          animationEndPosition: Offset(areaSize.width - defaultLeafSize, 0),
          rotationStartAngle: 0.5,
          rotationEndAngle: -0.25,
        ),
        animatedLeaf(
          animationEndPosition: Offset(
            areaSize.width - defaultLeafSize - 60,
            40,
          ),
          rotationStartAngle: -0.5,
          rotationEndAngle: 0.55,
        ),
        animatedLeaf(
          animationEndPosition: Offset(
            areaSize.width - defaultLeafSize / 2,
            90,
          ),
          rotationStartAngle: -0.5,
          rotationEndAngle: 0.55,
        ),
        animatedLeaf(
          animationEndPosition: animationStartPosition.translate(90, 100),
          rotationStartAngle: -0.5,
          rotationEndAngle: 0.55,
          imagePath: Assets.images.leaf2.path,
          leafSize: defaultLeafSize * 1.2,
        ),
        Positioned.fill(
          child: Align(
            child: Assets.images.plate.image(
              width: plateSize,
              height: plateSize,
            ),
          ),
        ).animate().scale(duration: 500.milliseconds),
        Positioned.fill(
          child: Align(
            alignment: AlignmentGeometry.center.add(
              const AlignmentGeometry.xy(0.7, 0.5),
            ),
            child: Assets.images.lettuce
                .image(
                  width: defaultLeafSize * 1.4,
                  height: defaultLeafSize * 1.4,
                )
                .animate(delay: 500.ms)
                .rotate(duration: 400.ms, begin: -0.5, end: -0.4)
                .then()
                .rotate(duration: 400.ms, begin: -0.4, end: -0.5)
                .then()
                .rotate(duration: 400.ms, begin: -0.5, end: -0.4),
          ),
        ).animate().scale(duration: 500.milliseconds),
      ],
    );
  }
}
