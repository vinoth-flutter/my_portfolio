import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hover_widget/hover_widget.dart';
import 'package:my_portfolio/core/mixins/text_mixin.dart';
import 'package:my_portfolio/core/widgets/my_tab.dart';
import 'package:my_portfolio/core/widgets/my_tab_bar.dart';
import 'package:my_portfolio/core/widgets/my_view.dart';
import 'package:my_portfolio/feature/about/about_view.dart';
import 'package:my_portfolio/feature/experience/experience_view.dart';
import 'package:my_portfolio/feature/project/project_view.dart';

import '../../core/mixins/color_mixin.dart';
import '../../core/mixins/device_mixin.dart';
import '../../core/widgets/toggle_switch.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with TextMixin, ColorMixin, DeviceMixin, SingleTickerProviderStateMixin {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  TabController? tabController;
  List<MyView> myView = [
    MyView(
      tab: MyTab(title: "About Me"),
      content: AboutView(),
    ),
    MyView(
      tab: MyTab(title: "Experience"),
      content: ExperienceView(),
    ),
    MyView(
      tab: MyTab(title: "Projects"),
      content: ProjectView(),
    ),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(length: myView.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final width =
        View.of(context).physicalSize.width / View.of(context).devicePixelRatio;
    final height =
        View.of(context).physicalSize.height /
        View.of(context).devicePixelRatio;
    return Scaffold(
      key: scaffoldKey,
      endDrawer: getType(width) == ScreenType.desktop ? null : drawer(),
      /*appBar: AppBar(
        backgroundColor: colorScheme.inversePrimary,
        actions: getType(width) == ScreenType.desktop
            ? [
                HoverWidget(
                  child: Text(
                    "About Me",
                    style: textTheme.titleSmall!.copyWith(fontSize: 5.sp),
                  ),
                ),
                SizedBox(width: 5.w),
                HoverWidget(
                  child: Text(
                    "Experiences",
                    style: textTheme.titleSmall!.copyWith(fontSize: 5.sp),
                  ),
                ),
                SizedBox(width: 5.w),
                HoverWidget(
                  child: Text(
                    "Projects",
                    style: textTheme.titleSmall!.copyWith(fontSize: 5.sp),
                  ),
                ),
                SizedBox(width: 5.w),
                MyToggleSwitch(),
              ]
            : [],
      ),*/
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 1024) {
            return desktopView();
          } else {
            return mobileView();
          }
        },
      ),
    );
  }

  Widget desktopView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            MyTabBar(
              controller:
                  tabController ??
                  TabController(length: myView.length, vsync: this),
              tabs: myView.map((e) => e.tab).toList(),
            ),
            Positioned(right: 5.w, child: MyToggleSwitch()),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: myView.map((e) => e.content).toList(),
          ),
        ),
      ],
    );
  }

  Widget mobileView() {
    final width =
        View.of(context).physicalSize.width / View.of(context).devicePixelRatio;
    return SizedBox(
      width: width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            color: colorScheme.primary,
            width: width,
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () => scaffoldKey.currentState!.openEndDrawer(),
              icon: Icon(Icons.menu, color: colorScheme.inverseSurface),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: myView.map((e) => e.content).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget drawer() {
    return Drawer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: ListView(
              children: myView
                  .map(
                    (e) => Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(15.r),
                      child: HoverWidget(
                        onTap: () {},
                        child: Text(
                          e.tab.title,
                          style: textTheme.titleSmall!.copyWith(
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          MyToggleSwitch(),
          SizedBox(height: 15.h),
        ],
      ),
    );
  }
}
