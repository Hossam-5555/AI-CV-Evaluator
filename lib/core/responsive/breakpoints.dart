/// Layout breakpoints — phone < 600, tablet >= 600.
abstract final class Breakpoints {
  static const double phone = 600;
  static const double tablet = 600;
  static const double desktop = 1024;

  static bool isPhone(double width) => width < phone;
  static bool isTablet(double width) => width >= tablet && width < desktop;
  static bool isDesktop(double width) => width >= desktop;
  static bool isTabletOrWider(double width) => width >= tablet;
}
