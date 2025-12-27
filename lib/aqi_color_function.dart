import 'dart:ui';

import 'package:flutter/material.dart';

Color getAqiColor(int aqi) {
  switch (aqi) {
    case 1:
      return Colors.green;          // Good
    case 2:
      return Colors.lightGreen;     // Fair
    case 3:
      return Colors.yellow;         // Moderate
    case 4:
      return Colors.orange;         // Poor
    case 5:
      return Colors.red;            // Very Poor
    default:
      return Colors.grey;
  }
}
