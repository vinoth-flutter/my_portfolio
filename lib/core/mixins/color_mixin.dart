import 'package:flutter/material.dart';

mixin ColorMixin<T extends StatefulWidget> on State<T> {
  ColorScheme get colorScheme => Theme.of(context).colorScheme;
}
