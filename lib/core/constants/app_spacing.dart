class AppSpacing {
  AppSpacing._();

  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 40;
  static const double xxl = 64;
  static const double section = 96;
  static const double maxContent = 1320;

  static double pagePadding(double width) {
    if (width < 720) return 20;
    if (width < 1100) return 40;
    return 64;
  }

  static bool isMobile(double width) => width < 800;
  static bool isDesktop(double width) => width >= 1100;
}
