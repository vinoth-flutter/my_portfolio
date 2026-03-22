import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_portfolio/core/utils/themes/theme_notifier.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../utils/responsive_scale.dart';

class MyToggleSwitch extends ConsumerWidget {
  const MyToggleSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<ThemeMode>(themeModeProvider, (previous, next) {
      debugPrint("Theme changed: $next");
    });
    final themeMode = ref.watch(themeModeProvider);
    int currentIndex;

    if (themeMode == ThemeMode.system) {
      final brightness = MediaQuery.of(context).platformBrightness;
      currentIndex = brightness == Brightness.dark ? 0 : 1;
    } else {
      currentIndex = themeMode == ThemeMode.dark ? 0 : 1;
    }
    final s = ResponsiveScale.scale;
    return ToggleSwitch(
      minWidth: (28 * s).w,
      minHeight: (52 * s).h,
      initialLabelIndex: currentIndex,
      cornerRadius: (12 * s).r,
      activeFgColor: Colors.white,
      inactiveBgColor: Colors.grey,
      inactiveFgColor: Colors.white,
      totalSwitches: 2,
      icons: [Icons.lightbulb_outline, Icons.lightbulb],
      iconSize: (10 * s).sp,
      activeBgColors: [
        [Colors.black45, Colors.black26],
        [Colors.yellow, Colors.orange],
      ],
      animate: true,
      // with just animate set to true, default curve = Curves.easeIn
      curve: Curves.bounceInOut,
      // animate must be set to true when using custom curve
      onToggle: (index) {
        ref.read(themeModeProvider.notifier).toggleTheme(index ?? 0);
        print('switched to: $index');
      },
    );
  }
}
