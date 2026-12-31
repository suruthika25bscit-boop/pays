import 'package:flutter/material.dart';

class ResponsiveBreakpoints {
  static bool isCompact(BuildContext context) => MediaQuery.sizeOf(context).width < 360;
  static bool isTablet(BuildContext context) => MediaQuery.sizeOf(context).width >= 600;

  static int gridColumns(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) return 4;
    if (width >= 600) return 3;
    return 2;
  }

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) return 32;
    if (width >= 600) return 28;
    if (width < 360) return 14;
    return 20;
  }
}

class ResponsiveContent extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const ResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth = 760,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
