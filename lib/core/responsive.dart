import 'package:flutter/material.dart';

/// Satu codebase: mobile < 900px, web >= 900px.
class Responsive extends StatelessWidget {
  const Responsive({super.key, required this.mobile, required this.web});

  final Widget mobile;
  final Widget web;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return constraints.maxWidth >= 900 ? web : mobile;
      },
    );
  }
}
