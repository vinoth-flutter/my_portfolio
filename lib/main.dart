import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:my_portfolio/feature/home/home_view.dart';

import 'core/mixins/text_mixin.dart';
import 'core/utils/themes/theme.dart';
import 'core/utils/themes/theme_notifier.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  usePathUrlStrategy();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        final width =
            View.of(context).physicalSize.width /
            View.of(context).devicePixelRatio;
        return MaterialApp(
          title: "Vinoth's Portfolio",
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(width),
          darkTheme: AppTheme.dark(width),
          themeMode: themeMode,
          home: child,
        );
      },
      child: const HomeView(),
    );
  }
}
