import 'package:flutter/material.dart';

/// Hilfsfunktionen für responsive Layouts auf Desktop und Mobile
class ResponsiveUtils {
  /// Breakpoints für verschiedene Bildschirmgrößen
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  /// Prüft ob aktuell Mobile (Portrait)
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakpoint;
  }

  /// Prüft ob aktuell Tablet
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < desktopBreakpoint;
  }

  /// Prüft ob aktuell Desktop
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktopBreakpoint;
  }

  /// Gibt die optimale Content-Breite zurück
  static double getContentWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    if (screenWidth >= desktopBreakpoint) {
      return 1200; // Max Breite für Desktop
    } else if (screenWidth >= tabletBreakpoint) {
      return screenWidth * 0.9;
    } else {
      return screenWidth;
    }
  }

  /// Berechnet responsive Padding
  static EdgeInsets getResponsivePadding(BuildContext context) {
    if (isDesktop(context)) {
      return const EdgeInsets.symmetric(horizontal: 48, vertical: 24);
    } else if (isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
    } else {
      return const EdgeInsets.symmetric(horizontal: 16, vertical: 16);
    }
  }

  /// Berechnet responsive Spacing zwischen Elementen
  static double getResponsiveSpacing(BuildContext context) {
    if (isDesktop(context)) return 32;
    if (isTablet(context)) return 24;
    return 16;
  }

  /// Berechnet Grid-Spalten basierend auf Bildschirmbreite
  static int getGridCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= desktopBreakpoint) return 4;
    if (width >= tabletBreakpoint) return 3;
    if (width >= mobileBreakpoint) return 2;
    return 1;
  }
}

/// Widget für responsive Layouts
class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    if (ResponsiveUtils.isDesktop(context)) {
      return desktop ?? tablet ?? mobile;
    }
    if (ResponsiveUtils.isTablet(context)) {
      return tablet ?? mobile;
    }
    return mobile;
  }
}

/// Container mit max Breite für Desktop
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
          padding: padding ?? ResponsiveUtils.getResponsivePadding(context),
          child: child,
        ),
      ),
    );
  }
}

/// Sidebar-Layout für Desktop
class DesktopLayout extends StatelessWidget {
  final Widget sidebar;
  final Widget content;
  final int sidebarFlex;
  final int contentFlex;

  const DesktopLayout({
    super.key,
    required this.sidebar,
    required this.content,
    this.sidebarFlex = 1,
    this.contentFlex = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: sidebarFlex,
          child: sidebar,
        ),
        Expanded(
          flex: contentFlex,
          child: content,
        ),
      ],
    );
  }
}
