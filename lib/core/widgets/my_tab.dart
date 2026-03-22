import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hover_widget/hover_widget.dart';
import 'package:my_portfolio/core/mixins/text_mixin.dart';

class MyTab extends StatefulWidget {
  const MyTab({super.key, required this.title});

  final String title;

  @override
  State<MyTab> createState() => _MyTabState();
}

class _MyTabState extends State<MyTab> with TextMixin {
  @override
  Widget build(BuildContext context) {
    return Tab(
      child: HoverWidget(
        child: Text(
          widget.title,
          style: textTheme.titleSmall!.copyWith(fontSize: 5.sp),
        ),
      ),
    );
  }
}
