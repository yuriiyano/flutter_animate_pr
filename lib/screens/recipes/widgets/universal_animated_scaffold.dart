import 'package:flutter/material.dart';

typedef AnimatedAppBarBuilder =
    PreferredSizeWidget Function(
      BuildContext context,
      AnimationController controller,
      double appBarHeight,
    );

typedef AnimatedBodyBuilder =
    Widget Function(
      BuildContext context,
      AnimationController controller,
    );

class UniversalAnimatedScaffold extends StatefulWidget {
  const UniversalAnimatedScaffold({
    super.key,
    required this.appBarBuilder,
    required this.bodyBuilder,
    this.animationDuration = const Duration(seconds: 3),
    this.bodyShowDelay,
    this.backgroundColor,
    this.appBarHeight = 64,
    this.onAnimationComplete,
  });

  /// Builder for the animated app bar.
  /// Provides the [AnimationController] to sync animations.
  final AnimatedAppBarBuilder appBarBuilder;

  /// Builder for the body.
  /// This will be conditionally shown based on [bodyShowDelay].
  final AnimatedBodyBuilder bodyBuilder;

  /// Total duration of the animation scene.
  final Duration animationDuration;

  /// Optional delay before showing the body.
  /// Useful if the body should wait for the app bar intro to finish.
  final Duration? bodyShowDelay;

  /// Background color of the scaffold.
  final Color? backgroundColor;

  final double appBarHeight;

  /// Callback when the animation completes.
  final VoidCallback? onAnimationComplete;

  @override
  State<UniversalAnimatedScaffold> createState() =>
      _UniversalAnimatedScaffoldState();
}

class _UniversalAnimatedScaffoldState extends State<UniversalAnimatedScaffold>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    //!
    if (widget.onAnimationComplete != null) {
      _controller.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onAnimationComplete?.call();
        }
      });
    }

    // Start animation after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      // Pass controller to app bar builder
      appBar: widget.appBarBuilder(context, _controller, widget.appBarHeight),
      // We wrap the body in an AnimatedBuilder to handle the delay logic
      // efficiently without rebuilding the entire scaffold structure if possible,
      // but here we need to check the time for visibility.
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          if (widget.bodyShowDelay != null) {
            // Calculate current duration based on value
            // (Controller doesn't always expose current duration directly in easy way for Value)
            final currentMillis =
                _controller.value * widget.animationDuration.inMilliseconds;

            if (currentMillis < widget.bodyShowDelay!.inMilliseconds) {
              return const SizedBox.shrink();
            }
          }
          // Once the delay is passed, show the body.
          // We pass the controller in case the body needs to run its own animations
          // synced to the same timeline.
          return widget.bodyBuilder(context, _controller);
        },
      ),
    );
  }
}
