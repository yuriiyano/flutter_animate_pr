// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';

//TODO(Yura): Not finished
// Represents a single step in a sequential animation.
// class AnimationStep {
//   /// The duration of this step.
//   /// If [children] are provided (parallel step), this is the maximum duration
//   /// among them or can be manually specified to prolong the step.
//   final Duration duration;

//   final List<Effect> effects;

//   final Widget? child;

//   Widget builder(Duration delay) {
//     if (child == null) return Container();
//     return Animate(
//       delay: delay,
//       effects: effects,
//       child: child!,
//     );
//   }

//   /// The builders for parallel widget steps.
//   /// Each receives the calculated start delay for this step (all start together).
//   final List<Widget Function(Duration delay)>? children;

//   /// Creates a single sequential step.
//   const AnimationStep({
//     required this.duration,
//     required this.effects,
//     required this.child,
//   }) : children = null;

//   /// Creates a step where multiple animations run in parallel.
//   /// The next step in the sequence will start after [duration].
//   const AnimationStep.parallel({
//     required this.duration,
//     required this.effects,
//     required this.children,

//   }) : child = null;
// }

// /// A builder that orchestrates a list of [AnimationStep]s.
// /// It calculates the cumulative delay for each step and provides it to the builders.
// class SequentialAnimationBuilder extends StatelessWidget {
//   const SequentialAnimationBuilder({
//     super.key,
//     required this.steps,
//     this.initialDelay = Duration.zero,
//     this.controller,
//     required this.builder,
//   });

//   /// The list of animation steps to execute sequentially.
//   final List<AnimationStep> steps;

//   /// Optional initial delay before the first step starts.
//   final Duration initialDelay;

//   /// Optional external controller. If provided, the internal logic just relies
//   /// on the delays assuming the controller is driven elsewhere (or here).
//   /// Note: The simpler usage is just using the calculated delays with `flutter_animate`
//   /// which manages its own tickers, or passing these delays to widgets that share a controller.
//   final AnimationController? controller;

//   /// The final builder that constructs the UI given the built widgets.
//   /// This is needed because the steps define *what* to build, but not *how* to layout them.
//   /// The `children` list passed to this builder contains the widgets returned by the steps' builders.
//   final Widget Function(BuildContext context, List<Widget> children) builder;

//   @override
//   Widget build(BuildContext context) {
//     final builtWidgets = <Widget>[];
//     var currentDelay = initialDelay;

//     for (final step in steps) {
//       if (step.builder != null) {
//         // Single widget step
//         builtWidgets.add(step.builder!(currentDelay));
//       } else if (step.children != null) {
//         // Parallel widget step
//         for (final childBuilder in step.children!) {
//           builtWidgets.add(childBuilder(currentDelay));
//         }
//       }

//       // Increment delay for the next step
//       currentDelay += step.duration;
//     }

//     return builder(context, builtWidgets);
//   }
// }
