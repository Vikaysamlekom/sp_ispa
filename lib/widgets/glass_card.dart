import 'package:flutter/material.dart';
import 'package:sp_ispa/core/theme.dart';

/// Kartu kaca: permukaan putih semi-transparan, tepi 1px, bayangan lembut.
/// Blur 20 diterapkan sekali oleh [BlurBackground] (lebih ringan di web).
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.margin = EdgeInsets.zero,
    this.radius = AppRadius.card,
    this.width,
    this.height,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final double radius;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget content = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.glassBorder, width: 1),
        boxShadow: AppElevation.glass,
      ),
      child: child,
    );

    if (onTap == null) return Container(margin: margin, child: content);
    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(margin: margin, child: content),
      ),
    );
  }
}
