import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:stx_animations/styles/index.dart';

class AnimatedAvatarAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const AnimatedAvatarAppBar({
    super.key,
    required this.controller,
    required this.title,
    required this.avatarImagePath,
    this.avatarSize = 60,
    this.avatarOriginalPositionVerticalShift = 0,
    this.actions,
    this.actionsPadding = const EdgeInsets.symmetric(horizontal: 24),
    this.height = 64,
    this.elevation,
    this.backgroundColor,
  });

  final AnimationController controller;

  final String title;

  final List<Widget>? actions;
  final EdgeInsets actionsPadding;

  final String avatarImagePath;
  final int avatarSize;
  final double avatarOriginalPositionVerticalShift;

  final double height;
  final double? elevation;
  final Color? backgroundColor;

  @override
  Size get preferredSize => Size.fromHeight(height);

  static const _avatarAnimationDurations = [
    Duration(milliseconds: 300),
    Duration(milliseconds: 400),
    Duration(milliseconds: 200),
    Duration(milliseconds: 700),
  ];

  /// The total duration of the avatar animation sequence
  static Duration get totalDuration =>
      _avatarAnimationDurations.reduce((a, b) => a + b);

  Offset _calculateAvatarBeginPosition(Size size, double topPadding) {
    final screenCenterX = size.width / 2;
    final screenCenterY = size.height / 2;
    return Offset(
      screenCenterX,
      screenCenterY + topPadding - avatarOriginalPositionVerticalShift,
    );
  }

  Offset _calculateAvatarEndPosition(Size size, double topPadding) {
    final positionX = size.width - actionsPadding.right - (avatarSize / 2);
    final positionY = topPadding + (height / 2);
    return Offset(positionX, positionY);
  }

  Duration _calculateWaitDuration(Duration? total, Duration used) {
    return total != null && total > used ? total - used : Duration.zero;
  }

  List<Effect> _buildTitleEffects(
    Duration startDelay,
    Duration duration,
    Duration waitDuration,
  ) {
    return [
      FadeEffect(
        delay: startDelay,
        duration: duration,
        begin: 0,
        end: 1,
      ),
      MoveEffect(
        delay: startDelay,
        duration: duration,
        begin: const Offset(50, 0),
      ),
      CustomEffect(
        delay: totalDuration,
        duration: waitDuration,
        builder: (context, value, child) => child,
      ),
    ];
  }

  List<Effect> _buildAvatarEffects(Offset moveOffset, Duration waitDuration) {
    const double scaleBy = 3;
    const d = _avatarAnimationDurations;

    return [
      ScaleEffect(
        delay: d[0],
        duration: d[1],
        begin: Offset.zero,
        end: const Offset(scaleBy, scaleBy),
      ),
      ScaleEffect(
        delay: d[0] + d[1] + d[2],
        duration: d[3],
        begin: const Offset(1, 1),
        end: const Offset(1 / scaleBy, 1 / scaleBy),
      ),
      MoveEffect(
        delay: d[0] + d[1] + d[2],
        duration: d[3],
        begin: moveOffset,
        curve: Curves.easeInQuint,
      ),
      CustomEffect(
        delay: totalDuration,
        duration: waitDuration,
        builder: (context, value, child) => child,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final topPadding = MediaQuery.paddingOf(context).top;

    // Calculate positions
    final avatarBeginPosition = _calculateAvatarBeginPosition(size, topPadding);
    final avatarEndPosition = _calculateAvatarEndPosition(size, topPadding);
    final moveOffset = Offset(
      -(avatarEndPosition.dx - avatarBeginPosition.dx),
      avatarBeginPosition.dy - avatarEndPosition.dy,
    );

    // Calculate timings
    final titleAnimationDuration = _avatarAnimationDurations.last - 300.ms;
    final titleStartDelay = totalDuration - titleAnimationDuration;

    // Wait effects
    final avatarWaitDuration = _calculateWaitDuration(
      controller.duration,
      totalDuration,
    );
    final titleWaitDuration = _calculateWaitDuration(
      controller.duration,
      titleStartDelay + titleAnimationDuration,
    );

    return AppBar(
      clipBehavior: Clip.none,
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor,
      elevation: elevation,
      actionsPadding: actionsPadding,
      title: Row(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                return Animate(
                  adapter: ValueAdapter(controller.value),
                  effects: _buildTitleEffects(
                    titleStartDelay,
                    titleAnimationDuration,
                    titleWaitDuration,
                  ),
                  child: child!,
                );
              },
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: FontFamily.poppins,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
      actions: [
        AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            return Animate(
              adapter: ValueAdapter(controller.value),
              effects: _buildAvatarEffects(moveOffset, avatarWaitDuration),
              child: child!,
            );
          },
          child: _AvatarCircle(
            size: avatarSize.toDouble(),
            imagePath: avatarImagePath,
          ),
        ),
      ],
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  final double size;
  final String imagePath;

  const _AvatarCircle({required this.size, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(imagePath),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(50),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
    );
  }
}
