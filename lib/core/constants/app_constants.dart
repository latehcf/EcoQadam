class AppConstants {
  AppConstants._();

  static const String appName = 'EcoQadam';
  static const String appVersion = '1.0.0';

  // Spacing
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  // Border radius
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusRound = 100.0;

  // Page padding
  static const double pagePaddingH = 16.0;
  static const double pagePaddingV = 20.0;

  // Responsive breakpoint
  static const double breakpointTablet = 700.0;

  // Eco level thresholds (points)
  static const List<int> levelThresholds = [
    0, 100, 300, 600, 1000, 1500, 2100, 2800, 3600, 4500,
    5500, 6600, 7800, 9100, 10500,
  ];
}
