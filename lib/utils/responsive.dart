import 'package:flutter/widgets.dart';

class Responsive {
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double textScaleFactor(BuildContext context) {
    return MediaQuery.of(context).textScaleFactor;
  }

  static bool isMobile(BuildContext context) {
    return screenWidth(context) < 600;
  }

  static bool isTablet(BuildContext context) {
    return screenWidth(context) >= 600 && screenWidth(context) < 1200;
  }

  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= 1200;
  }

  static double getResponsiveValue(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    } else if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }

  // Responsive font size based on screen width
  static double fontSize(BuildContext context, double baseSize) {
    final width = screenWidth(context);
    if (width < 360) {
      return baseSize * 0.85; // Small phones
    } else if (width < 400) {
      return baseSize * 0.9; // Normal phones
    } else if (width < 600) {
      return baseSize; // Large phones
    } else if (width < 900) {
      return baseSize * 1.1; // Tablets
    } else {
      return baseSize * 1.2; // Desktop
    }
  }

  // Responsive spacing
  static double spacing(BuildContext context, double baseSpacing) {
    final width = screenWidth(context);
    if (width < 360) {
      return baseSpacing * 0.8;
    } else if (width < 600) {
      return baseSpacing;
    } else {
      return baseSpacing * 1.2;
    }
  }

  // Responsive padding
  static EdgeInsets padding(BuildContext context, {
    double? all,
    double? horizontal,
    double? vertical,
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) {
    final baseAll = all ?? 0.0;
    final baseHorizontal = horizontal ?? baseAll;
    final baseVertical = vertical ?? baseAll;
    final spacingFactor = spacing(context, 1.0);
    
    return EdgeInsets.only(
      top: (top ?? baseVertical) * spacingFactor,
      bottom: (bottom ?? baseVertical) * spacingFactor,
      left: (left ?? baseHorizontal) * spacingFactor,
      right: (right ?? baseHorizontal) * spacingFactor,
    );
  }

  // Responsive width percentage
  static double widthPercent(BuildContext context, double percent) {
    return screenWidth(context) * percent;
  }

  // Responsive height percentage
  static double heightPercent(BuildContext context, double percent) {
    return screenHeight(context) * percent;
  }
}




