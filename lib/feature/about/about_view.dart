import 'package:flutter/material.dart';
import 'package:my_portfolio/core/mixins/color_mixin.dart';
import 'package:my_portfolio/core/mixins/text_mixin.dart';

class AboutView extends StatefulWidget {
  const AboutView({super.key});

  @override
  State<AboutView> createState() => _AboutViewState();
}

class _AboutViewState extends State<AboutView> with TextMixin, ColorMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorScheme.secondary,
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
    return SingleChildScrollView();
  }

  Widget mobileView() {
    return SingleChildScrollView();
  }
}
