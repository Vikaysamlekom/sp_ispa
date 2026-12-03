import 'package:flutter/material.dart';
import 'package:sp_ispa/core/constants.dart';
import 'package:sp_ispa/core/theme.dart';

/// Input angka dengan tombol −/+ (area sentuh minimal 44px).
class GlassInput extends StatefulWidget {
  const GlassInput({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    required this.min,
    required this.max,
    this.unit,
    this.errorText,
    this.step = 1,
  });

  final String label;
  final double? value;
  final ValueChanged<double?> onChanged;
  final double min;
  final double max;
  final String? unit;
  final String? errorText;
  final double step;

  @override
  State<GlassInput> createState() => _GlassInputState();
}

class _GlassInputState extends State<GlassInput> {
  late final TextEditingController _controller;
  late final FocusNode _focus;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _format(widget.value));
    _focus = FocusNode();
  }

  @override
  void didUpdateWidget(GlassInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && !_focus.hasFocus) {
      _controller.text = _format(widget.value);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  static String _format(double? v) => v == null ? '' : v.toStringAsFixed(1);

  void _set(double? v) {
    if (v != null) v = v.clamp(widget.min, widget.max);
    _controller.text = _format(v);
    widget.onChanged(v);
  }

  void _stepBy(double delta) {
    final double base = widget.value ?? widget.min;
    _set(base + delta);
  }

  @override
  Widget build(BuildContext context) {
    final double? current = widget.value;
    return Semantics(
      label: widget.label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(widget.label, style: AppText.bodyStrong),
          const SizedBox(height: 8),
          Container(
                decoration: BoxDecoration(
                  color: AppColors.glass,
                  borderRadius: BorderRadius.circular(AppRadius.input),
                  border:
                      Border.all(color: AppColors.glassBorder, width: 1),
                  boxShadow: AppElevation.glass,
                ),
                child: Row(
                  children: <Widget>[
                    Tooltip(
                      message: 'Kurangi ${widget.label}',
                      child: Semantics(
                        button: true,
                        label: 'Kurangi ${widget.label}',
                        child: SizedBox(
                          width: 48,
                          height: 56,
                          child: IconButton(
                            icon: const Icon(Icons.remove, color: AppColors.ink),
                            onPressed: () => _stepBy(-widget.step),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        focusNode: _focus,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textAlign: TextAlign.center,
                        style: AppText.bodyStrong.copyWith(fontSize: 17),
                        decoration: InputDecoration(
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          hintText: '—',
                          hintStyle: AppText.caption,
                          suffixText: widget.unit,
                          suffixStyle: AppText.caption,
                          errorText: widget.errorText,
                        ),
                        onChanged: (String text) {
                          final double? parsed = double.tryParse(
                            text.replaceFirst(',', '.'),
                          );
                          // Jangan menimpa teks saat pengguna masih mengetik.
                          widget.onChanged(parsed);
                        },
                      ),
                    ),
                    Tooltip(
                      message: 'Tambah ${widget.label}',
                      child: Semantics(
                        button: true,
                        label: 'Tambah ${widget.label}',
                        child: SizedBox(
                          width: 48,
                          height: 56,
                          child: IconButton(
                            icon: const Icon(Icons.add, color: AppColors.ink),
                            onPressed: () => _stepBy(widget.step),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
          ),
          if (current == null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('Belum diisi', style: AppText.caption),
            ),
        ],
      ),
    );
  }
}

/// Batas suhu/batuk dipakai widget saat meng-clamp nilai tombol.
class GlassInputLimits {
  GlassInputLimits._();

  static const double suhuMin = AppLimits.suhuMin;
  static const double suhuMax = AppLimits.suhuMax;
  static const double batukMin = AppLimits.batukMin;
  static const double batukMax = AppLimits.batukMax;
}
