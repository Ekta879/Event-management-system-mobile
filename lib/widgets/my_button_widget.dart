import 'package:flutter/material.dart';

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({
    super.key,
    required this.onPressed,
    required this.style,
    required this.height,
    required this.child,
  });

  final VoidCallback? onPressed;
  final ButtonStyle style;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(onPressed: onPressed, style: style, child: child),
    );
  }
}
