// lib/core/utils/responsive_utils.dart
//
// Breakpoint helpers so widgets can adapt to mobile, tablet, and desktop widths.

import 'package:flutter/material.dart';

class Responsive {
  Responsive._();

  static const double _mobileBreakpoint = 600;
  static const double _tabletBreakpoint = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < _mobileBreakpoint;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return w >= _mobileBreakpoint && w < _tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= _tabletBreakpoint;

  /// Returns a value based on the current screen size.
  static T value<T>({
    required BuildContext context,
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    if (isDesktop(context)) return desktop;
    if (isTablet(context)) return tablet ?? desktop;
    return mobile;
  }

  /// Horizontal page padding that scales with screen width.
  static double horizontalPadding(BuildContext context) => value(
        context: context,
        mobile: 20.0,
        tablet: 40.0,
        desktop: 80.0,
      );

  /// Maximum content width for large screens.
  static double maxContentWidth(BuildContext context) => value(
        context: context,
        mobile: double.infinity,
        tablet: 900.0,
        desktop: 1200.0,
      );
}
