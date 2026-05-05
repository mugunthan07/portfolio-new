import 'package:flutter/material.dart';

// ── Breakpoints ──────────────────────────────────────────────────────────────
const double kMobile = 600;
const double kTablet = 1024;

/// Light-weight responsive helper.
/// Use [Responsive.of(context)] to get an instance, then query [isMobile],
/// [isTablet], [isDesktop] or call [val] to pick from three typed values.
class Responsive {
  Responsive._(this.width);

  factory Responsive.of(BuildContext context) =>
      Responsive._(MediaQuery.of(context).size.width);

  final double width;

  bool get isMobile => width < kMobile;
  bool get isTablet => width >= kMobile && width < kTablet;
  bool get isDesktop => width >= kTablet;

  /// Pick the right value for the current screen tier.
  T val<T>({required T mobile, required T tablet, required T desktop}) {
    if (isMobile) return mobile;
    if (isTablet) return tablet;
    return desktop;
  }

  // ── Shared spacing ────────────────────────────────────────────────────────

  /// Horizontal edge padding for sections.
  double get hPad => val(mobile: 20.0, tablet: 40.0, desktop: 80.0);

  /// Vertical padding for sections.
  double get vPad => val(mobile: 56.0, tablet: 72.0, desktop: 100.0);

  // ── Typography scale ──────────────────────────────────────────────────────

  double get displayFont => val(mobile: 44.0, tablet: 60.0, desktop: 80.0);
  double get heroSubFont => val(mobile: 18.0, tablet: 22.0, desktop: 28.0);
  double get sectionHeadFont => val(mobile: 26.0, tablet: 30.0, desktop: 36.0);
  double get cardTitleFont => val(mobile: 16.0, tablet: 18.0, desktop: 22.0);
  double get bodyFont => val(mobile: 14.0, tablet: 15.0, desktop: 15.0);
}
