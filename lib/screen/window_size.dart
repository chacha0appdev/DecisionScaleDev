import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class WindowSize {
  static double? screenWidth;
  static double? screenHeight;

  static void init(BoxConstraints constraints) {
    screenWidth = constraints.maxWidth;
    screenHeight = constraints.maxHeight;
  }
}
