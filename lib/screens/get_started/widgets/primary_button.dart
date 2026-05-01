import 'package:flutter/material.dart';
import 'package:stx_animations/styles/index.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.onTap,
    required this.label,
    this.maxWidth,
    this.icon, this.labelAnimationWrapper,
  });

  final String label;
  final Icon? icon;
  final double? maxWidth;

  final Widget Function(Widget labelWidget)? labelAnimationWrapper;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: maxWidth,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 255, 209, 59),
          foregroundColor: Colors.black,
          textStyle: const TextStyle(
            fontFamily: FontFamily.poppins,
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        ),
        onPressed: onTap,
        label: labelAnimationWrapper == null ? Text(label) : labelAnimationWrapper!(Text(label)),
        icon: icon,
      ),
    );
  }
}
