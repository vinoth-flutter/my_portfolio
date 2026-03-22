enum ScreenType { mobile, tablet, desktop }

mixin DeviceMixin {
  ScreenType getType(double width) {
    if (width < 600) return ScreenType.mobile; // mobile
    if (width < 1024) return ScreenType.tablet; // tablet
    return ScreenType.desktop; // desktop
  }
}
