import 'package:flutter/material.dart';

mixin TextMixin<T extends StatefulWidget> on State<T> {
  TextTheme get textTheme => Theme.of(context).textTheme;
}