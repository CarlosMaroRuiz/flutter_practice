import 'package:flutter/material.dart';

extension ResponsiveExtension on BuildContext {
  /// Ancho de pantalla
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Alto de pantalla
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Device Pixel Ratio
  double get devicePixelRatio => MediaQuery.of(this).devicePixelRatio;

  /// Orientación
  Orientation get orientation => MediaQuery.of(this).orientation;

  /// Es portrait
  bool get isPortrait => orientation == Orientation.portrait;

  /// Es landscape
  bool get isLandscape => orientation == Orientation.landscape;

  /// Es mobile (ancho < 600)
  bool get isMobile => screenWidth < 600;

  /// Es tablet (ancho >= 600 y < 1200)
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;

  /// Es desktop (ancho >= 1200)
  bool get isDesktop => screenWidth >= 1200;

  /// Padding responsivo
  EdgeInsets get responsivePadding {
    if (isMobile) {
      return const EdgeInsets.all(16);
    } else if (isTablet) {
      return const EdgeInsets.all(24);
    } else {
      return const EdgeInsets.all(32);
    }
  }

  /// Font size responsivo
  double responsiveFontSize(
    double mobileSize,
    double tabletSize,
    double desktopSize,
  ) {
    if (isMobile) return mobileSize;
    if (isTablet) return tabletSize;
    return desktopSize;
  }

  /// Width responsivo
  double responsiveWidth(
    double mobileWidth,
    double tabletWidth,
    double desktopWidth,
  ) {
    if (isMobile) return mobileWidth;
    if (isTablet) return tabletWidth;
    return desktopWidth;
  }
}