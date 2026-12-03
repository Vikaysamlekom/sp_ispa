import 'package:flutter/material.dart';
import 'package:sp_ispa/core/theme.dart';

/// Toggle pil-shaped Ya / Tidak. null = belum dijawab.
class YesNoToggle extends StatelessWidget {
  const YesNoToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.compact = false,
  });

  final bool? value;
  final ValueChanged<bool> onChanged;
  final String? label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final Widget control = Container(
      height: 44,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.glassBorder, width: 1),
        boxShadow: AppElevation.glass,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _Pilihan(
            teks: 'Ya',
            terpilih: value == true,
            onTap: () => onChanged(true),
            compact: compact,
          ),
          _Pilihan(
            teks: 'Tidak',
            terpilih: value == false,
            onTap: () => onChanged(false),
            compact: compact,
          ),
        ],
      ),
    );

    if (label == null) return control;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label!, style: AppText.bodyStrong),
        const SizedBox(height: 8),
        control,
      ],
    );
  }
}

class _Pilihan extends StatelessWidget {
  const _Pilihan({
    required this.teks,
    required this.terpilih,
    required this.onTap,
    required this.compact,
  });

  final String teks;
  final bool terpilih;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Jawab $teks',
      child: Semantics(
        button: true,
        selected: terpilih,
        label: teks,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            height: 44,
            constraints: BoxConstraints(minWidth: compact ? 60 : 76),
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 18),
            decoration: BoxDecoration(
              color: terpilih ? AppColors.ink : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              teks,
              style: AppText.bodyStrong.copyWith(
                color: terpilih ? AppColors.white : AppColors.secondary,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
