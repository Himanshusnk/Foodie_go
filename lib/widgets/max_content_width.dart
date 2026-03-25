import 'package:flutter/material.dart';

class MaxContentWidth extends StatelessWidget {
  const MaxContentWidth({
    super.key,
    required this.child,
    this.maxWidth = 1000,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
