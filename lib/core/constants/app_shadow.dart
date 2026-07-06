import 'package:flutter/material.dart';

class AppShadow {
  AppShadow._();

  static List<BoxShadow> get card => [
    BoxShadow(
      color: Colors.black.withOpacity(.25),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];
}
