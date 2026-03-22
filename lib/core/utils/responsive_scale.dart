import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResponsiveScale {
  static double get scale {
    final width = ScreenUtil().screenWidth;

    if (width < 600) return 1.0; // mobile
    if (width < 1024) return 0.8; // tablet
    return 0.7; // desktop
  }
}
