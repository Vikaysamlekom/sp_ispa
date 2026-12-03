import 'package:flutter/material.dart';
import 'package:sp_ispa/core/theme.dart';

/// Tiga lingkaran blur (sigma 70, opacity .6) + saturasi 160% di belakang kaca.
class BlurBackground extends StatelessWidget {
  const BlurBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: <Widget>[
        // Lapisan statis: di-isolasi agar tidak ikut repaint saat form berubah.
        RepaintBoundary(
          child: ColorFiltered(
            colorFilter: AppFilters.saturate160,
            child: const Stack(
              clipBehavior: Clip.hardEdge,
              children: <Widget>[
                Positioned(
                  top: -140,
                  left: -110,
                  child: _Orb(color: AppColors.orb1, size: 320),
                ),
                Positioned(
                  top: 110,
                  right: -150,
                  child: _Orb(color: AppColors.orb2, size: 380),
                ),
                Positioned(
                  bottom: -170,
                  left: 70,
                  child: _Orb(color: AppColors.orb3, size: 360),
                ),
              ],
            ),
          ),
        ),
        // SATU blur global untuk seluruh kaca, bukan per kartu.
        // RepaintBoundary harus di DALAM Positioned agar ParentData Stack benar.
        Positioned.fill(
          child: RepaintBoundary(
            child: BackdropFilter(
              filter: AppFilters.glassBlur,
              child: const SizedBox.expand(),
            ),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.6,
      child: ImageFiltered(
        imageFilter: AppFilters.orbBlur,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}
