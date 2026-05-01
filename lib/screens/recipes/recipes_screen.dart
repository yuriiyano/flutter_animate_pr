import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:stx_animations/screens/recipes/widgets/index.dart';
import 'package:stx_animations/styles/index.dart';
// import 'package:stx_animations/utils/animation_sequencer.dart';

@RoutePage()
class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    const totalAnimationDuration = Duration(
      milliseconds: 3000,
    ); // we should now it somehow in advance
    // we can set the duration in controller that == the duration of
    //the animation in the appbar, and in universal animated scaffold
    //we can set the delay to the total duration of the animation
    //(тобто шоб можна було обійтися без адаптера). контролер просто
    // скаже коли закінчиться анімація на appbar.

    final introDuration = AnimatedAvatarAppBar.totalDuration;

    final backgroundColorTween = ColorTween(
      begin: Colors.transparent,
      end: Colors.amber,
    );

    final tabCaptions = [
      'Popular',
      'Salad',
      'Breakfast',
      'Dinner',
      'Meat',
    ];

    final recipes = [
      RecipeCardData(
        title: 'Slicing with fruit',
        imagePath: Assets.images.plate.path,
        description: 'Easy to make slicing with fruit and meat',
        grams: 650,
        calories: 799,
      ),
      RecipeCardData(
        title: 'Baked ribs',
        imagePath: Assets.images.plate.path,
        description: 'Delicious baked ribs with garlic and herbs',
        grams: 1299,
        calories: 2999,
      ),
      RecipeCardData(
        title: 'Shrimp pasta',
        imagePath: Assets.images.plate.path,
        description: 'Shrimp pasta with tomato sauce and vegetables',
        grams: 400,
        calories: 1200,
      ),
      RecipeCardData(
        title: 'Grilled chicken',
        imagePath: Assets.images.plate.path,
        description: 'Grilled chicken with herbs and vegetables',
        grams: 500,
        calories: 1500,
      ),
      RecipeCardData(
        title: 'Grilled chicken',
        imagePath: Assets.images.plate.path,
        description: 'Grilled chicken with herbs and vegetables',
        grams: 500,
        calories: 1500,
      ),
    ];

    const tabBarStartAnimationDelay = Duration(milliseconds: 400);
    const tabBarItemAnimationDuration = Duration(milliseconds: 300);
    const tabBarCascadeDelayStep = Duration(milliseconds: 100);

    final popularSectionDelay =
        tabBarStartAnimationDelay +
        tabBarItemAnimationDuration +
        tabBarCascadeDelayStep * (tabCaptions.length - 1);
    final popularSectionDuration = 300.ms;

    final recipesListBaseDelay = popularSectionDelay + popularSectionDuration;
    const recipesListItemAnimationDuration = Duration(milliseconds: 400);
    const recipesListCascadeDelayStep = Duration(milliseconds: 100);

    final recipesListAnimationDuration =
        recipesListItemAnimationDuration +
        recipesListCascadeDelayStep * (recipes.length - 1);

    final showTitleDelay = recipesListBaseDelay + recipesListAnimationDuration;
    final showTitleDuration = 150.ms;

    final showDescriptionDelay =
        showTitleDelay + recipesListCascadeDelayStep * (recipes.length - 1);
    final showDescriptionDuration = 100.ms;

    // AnimationStep(
    //   duration: 400.ms, // maybe calc baased on effects.
    //   effects: [
    //     FadeEffect(
    //       duration: 400.ms,
    //       begin: 0,
    //     ),
    //     const MoveEffect(
    //       begin: Offset(30, 0),
    //       end: Offset.zero,
    //     ),
    //   ],
    //   child: const Row(
    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //     children: [
    //       Text(
    //         'Filter',
    //         style: TextStyle(
    //           fontFamily: FontFamily.poppins,
    //           fontSize: 22,
    //           fontWeight: FontWeight.w600,
    //           color: Colors.white,
    //         ),
    //       ),
    //       Icon(
    //         Icons.games_rounded,
    //         color: Colors.white,
    //         size: 32,
    //       ),
    //     ],
    //   ),
    // );

    return UniversalAnimatedScaffold(
      bodyShowDelay: introDuration,
      backgroundColor: Colors.black,
      appBarBuilder: (context, controller, appBarHeight) {
        // Calculate the intervals relative to total duration
        final startInterval = 1200 / totalAnimationDuration.inMilliseconds;
        final endInterval = 1600 / totalAnimationDuration.inMilliseconds;

        final backgroundCurve = CurvedAnimation(
          parent: controller,
          curve: Interval(startInterval, endInterval, curve: Curves.easeIn),
        );

        return PreferredSize(
          preferredSize: Size.fromHeight(appBarHeight),
          child: AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              final currentBackgroundColor = backgroundColorTween.evaluate(
                backgroundCurve,
              );

              return AnimatedAvatarAppBar(
                controller: controller,
                title: 'Hello world!',
                avatarImagePath: Assets.images.userAvatar.path,
                backgroundColor: currentBackgroundColor,
                height: appBarHeight,
              );
            },
          ),
        );
      },
      bodyBuilder: (context, controller) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            spacing: 18,
            children: [
              AnimatedTabBar(
                tabCaptions: tabCaptions,
                tabBarStartAnimationDelay: tabBarStartAnimationDelay,
                cascadeDelayStep: tabBarCascadeDelayStep,
                itemAnimationDuration: tabBarItemAnimationDuration,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:
                      [
                            const Text(
                              '3903 Popular',
                              style: TextStyle(
                                fontFamily: FontFamily.poppins,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const Icon(
                              Icons.confirmation_number_rounded,
                              color: Colors.white,
                              size: 32,
                            ),
                          ]
                          .animate(delay: popularSectionDelay)
                          .fadeIn(duration: popularSectionDuration)
                          .moveX(
                            begin: 30,
                          ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  // cacheExtent: 1000,
                  itemCount: recipes.length,
                  itemBuilder: (context, index) {
                    final itemDelay = recipesListCascadeDelayStep * index;

                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index < recipes.length - 1 ? 12 : 0,
                      ),
                      child:
                          RecipeCard(
                                data: recipes[index],
                                showTitleDuration: showTitleDuration,
                                showDescriptionDuration:
                                    showDescriptionDuration,
                                showTitleDelay: showTitleDelay + itemDelay,
                                showDescriptionDelay:
                                    showDescriptionDelay, // + itemDelay - removed to show them simultaneously
                              )
                              .animate(
                                delay: recipesListBaseDelay,
                              )
                              .fadeIn(
                                delay: itemDelay,
                                duration: recipesListItemAnimationDuration,
                              )
                              .moveX(
                                begin: size.width,
                              ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
