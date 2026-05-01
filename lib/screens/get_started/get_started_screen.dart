import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:stx_animations/router/router.gr.dart';
import 'package:stx_animations/screens/get_started/widgets/plate_widget.dart';
import 'package:stx_animations/screens/get_started/widgets/primary_button.dart';
import 'package:stx_animations/styles/index.dart';

@RoutePage()
class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen>
    with TickerProviderStateMixin {
  late AnimationController _exitPageController;
  late AnimationController _enterPageController;

  @override
  void initState() {
    super.initState();

    _exitPageController = AnimationController(vsync: this);
    _enterPageController = AnimationController(vsync: this);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _enterPageController.forward(),
    );
  }

  @override
  void dispose() {
    _exitPageController.dispose();
    _enterPageController.dispose();
    super.dispose();
  }

  void pushRouteWithExitAnimation(VoidCallback onPush) {
    // 1. Play exit animation
    _exitPageController.forward().then((_) {
      // 2. Navigate after animation finishes
      onPush();
      // 3. Reset controller so it's ready when we come back
      //! when replace remove it
      Future.delayed(1.seconds, () => _exitPageController.reset());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                const PlateWidget(),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    spacing: 22,
                    children: [
                      RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Find the perfect recipe',
                              style: TextStyle(
                                fontFamily: FontFamily.poppins,
                                fontSize: 36,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                height: 1,
                              ),
                            ),
                            TextSpan(
                              text: ' everyday',
                              style: TextStyle(
                                fontFamily: FontFamily.poppins,
                                fontSize: 32,
                                fontWeight: FontWeight.w600,
                                color: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ).animate().scale(
                        alignment: Alignment.bottomCenter,
                        duration: 500.ms,
                        curve: Curves.easeOutCubic,
                      ),
                      const Text(
                        'More than 20 thousand recipes of healthy and delicious food',
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: FontFamily.poppins,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ).animate().scale(
                        alignment: Alignment.topCenter,
                        duration: 500.ms,
                        curve: Curves.easeOutCubic,
                        delay: 500.ms,
                      ),
                      PrimaryButton(
                            maxWidth: double.infinity,
                            onTap: () => pushRouteWithExitAnimation(
                              // () => context.replaceRoute(const RecipesRoute()),
                              () => context.pushRoute(const RecipesRoute()),
                            ),
                            // try to add effects param with ScaleEffect and use Animate() inside
                            labelAnimationWrapper: (labelWidget) =>
                                labelWidget.animate().scale(
                                  duration: 350.ms,
                                  // delay: 1600.ms,
                                  delay: 1700.ms,
                                ),
                            label: 'Get Started',
                          )
                          .animate()
                          .fadeIn(delay: 300.ms)
                          .moveY(
                            begin: 200,
                            duration: 600.ms,
                            delay: 1000.ms,
                          ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        )
        .animate(
          controller: _exitPageController,
          autoPlay: false, // Don't play on load
        )
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(0.8, 0.8),
          duration: 400.milliseconds,
        )
        .blur(
          begin: Offset.zero,
          end: const Offset(10, 10),
        )
        .fadeOut()
        .animate(
          controller: _enterPageController,
          autoPlay: false, // Don't play on load
        )
        .fadeIn()
        .scale(
          begin: const Offset(0.7, 0.7),
          end: const Offset(1, 1),
          duration: 400.milliseconds,
        )
        .blur(
          begin: const Offset(10, 10),
          end: Offset.zero,
        );
  }
}
