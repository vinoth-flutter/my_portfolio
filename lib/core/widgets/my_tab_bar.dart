import 'package:flutter/material.dart';

class MyTabBar extends StatelessWidget {
  const MyTabBar({super.key, required this.controller, required this.tabs});

  final TabController controller;
  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final width =
        View.of(context).physicalSize.width / View.of(context).devicePixelRatio;
    return Container(
      width: width,
      color: Theme.of(context).colorScheme.primary,
      alignment: Alignment.centerRight,
      child: TabBar(tabs: tabs, controller: controller, isScrollable: true),
    );
  }
}
