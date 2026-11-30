import 'package:flutter/material.dart';

import 'breakpoints.dart';

typedef ResponsiveWidgetBuilder = Widget Function(
  BuildContext context,
  BoxConstraints constraints,
  bool isTablet,
);

/// Builds phone vs tablet layouts from [LayoutBuilder] — never hard-code widths.
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.builder,
    this.phone,
    this.tablet,
  });

  final ResponsiveWidgetBuilder builder;
  final WidgetBuilder? phone;
  final WidgetBuilder? tablet;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = Breakpoints.isTabletOrWider(constraints.maxWidth);
        if (phone != null && tablet != null) {
          return isTablet ? tablet!(context) : phone!(context);
        }
        return builder(context, constraints, isTablet);
      },
    );
  }
}

/// Horizontal page padding that scales with width.
EdgeInsetsDirectional responsivePadding(double width) {
  if (Breakpoints.isDesktop(width)) {
    return const EdgeInsetsDirectional.symmetric(horizontal: 48, vertical: 24);
  }
  if (Breakpoints.isTabletOrWider(width)) {
    return const EdgeInsetsDirectional.symmetric(horizontal: 32, vertical: 20);
  }
  return const EdgeInsetsDirectional.symmetric(horizontal: 20, vertical: 16);
}

double responsiveMaxContentWidth(double width) {
  if (Breakpoints.isDesktop(width)) return 1100;
  if (Breakpoints.isTabletOrWider(width)) return 900;
  return width;
}
