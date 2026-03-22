import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdaptiveSize {
  static double w(double mobile, double desktop) {
    return ScreenUtil().screenWidth >= 1024 ? desktop : mobile.w;
  }

  static double sp(double mobile, double desktop) {
    return ScreenUtil().screenWidth >= 1024 ? desktop : mobile.sp;
  }
}
