import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sp_ispa/core/constants.dart';
import 'package:sp_ispa/core/theme.dart';
import 'package:sp_ispa/data/symptoms.dart';
import 'package:sp_ispa/models/consultation_input.dart';
import 'package:sp_ispa/models/diagnosis_result.dart';
import 'package:sp_ispa/models/history_entry.dart';
import 'package:sp_ispa/providers/app_providers.dart';
import 'package:sp_ispa/widgets/glass_card.dart';
import 'package:sp_ispa/widgets/glass_input.dart';
import 'package:sp_ispa/widgets/yes_no_toggle.dart';

/// Form konsultasi dipakai mobile (satu kolom) maupun web (kolom kiri).
class ConsultationForm extends ConsumerStatefulWidget {
  const ConsultationForm({
    super.key,
    this.onProcessed,
    this.showProgress = false,
  });

  final VoidCallback? onProcessed;
  final bool showProgress;

  @override
  ConsumerState<ConsultationForm> createState() => _ConsultationFormState();
}

String? _errorFor(List<String> errors, String keyword) {
  final String pesan = errors.firstWhere(
    (String e) => e.contains(keyword),
    orElse: () => '',
  );
  return pesan.isEmpty ? null : pesan;
}

class _ConsultationFormState extends ConsumerState<ConsultationForm> {
  bool _showErrors = false;

  void _proses() {
    final ConsultationInput form = ref.read(formProvider);
    final List<String> errors = form.validate();
    if (errors.isNotEmpty) {
      setState(() => _showErrors = true);
      return;
    }

    ref.read(resultProvider.notifier).run(form);
    final DiagnosisResult hasil = ref.read(resultProvider)!;
    ref.read(historyProvider.notifier).add(
          HistoryEntry(
            waktu: DateTime.now(),
            penyakit: hasil.palingDekat.disease.name,
            kedekatan: hasil.nilaiKedekatan,
            inferensi: hasil.nilaiInferensi,
          ),
        );
    _showErrors = false;
    widget.onProcessed?.call();
  }

  void _reset() {
    ref.read(formProvider.notifier).reset();
    ref.read(resultProvider.notifier).clear();
    setState(() => _showErrors = false);
  }

  @override
  Widget build(BuildContext context) {
    final ConsultationInput form = ref.watch(formProvider);
    final List<String> errors =
        _showErrors ? form.validate() : <String>[];
    final int filled = form.filledCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (widget.showProgress) ...<Widget>[
          Text('Pertanyaan $filled dari 13', style: AppText.bodyStrong),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: filled / 13,
              minHeight: 8,
              backgroundColor: AppColors.glass,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (errors.isNotEmpty)
          GlassCard(
            margin: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Lengkapi jawaban berikut:', style: AppText.title),
                const SizedBox(height: 8),
                for (final String e in errors)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text('• $e', style: AppText.caption),
                  ),
              ],
            ),
          ),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              GlassInput(
                label: 'Suhu tubuh saat demam',
                value: form.temperature,
                min: AppLimits.suhuMin,
                max: AppLimits.suhuMax,
                unit: '°C',
                errorText: _errorFor(errors, 'Suhu'),
                onChanged: (double? v) =>
                    ref.read(formProvider.notifier).setSuhu(v),
              ),
              const SizedBox(height: 20),
              GlassInput(
                label: 'Frekuensi batuk per menit',
                value: form.coughPerMinute,
                min: AppLimits.batukMin,
                max: AppLimits.batukMax,
                unit: '/menit',
                step: 1,
                errorText: _errorFor(errors, 'Frekuensi batuk'),
                onChanged: (double? v) =>
                    ref.read(formProvider.notifier).setBatuk(v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Satu kartu untuk 11 gejala (dulu 11 kartu + 11 blur: berat di web).
        GlassCard(
          padding: const EdgeInsets.all(12),
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final int cols = constraints.maxWidth >= 460 ? 2 : 1;
              const double gap = 12;
              final double width =
                  (constraints.maxWidth - gap * (cols - 1)) / cols;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: <Widget>[
                  for (final Symptom s in yesNoSymptoms)
                    SizedBox(
                      width: width,
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(s.question, style: AppText.body),
                          ),
                          const SizedBox(width: 8),
                          YesNoToggle(
                            value: form.hasAnswer(s.id)
                                ? form.answers[s.id]
                                : null,
                            compact: true,
                            onChanged: (bool v) => ref
                                .read(formProvider.notifier)
                                .setAnswer(s.id, v),
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: <Widget>[
            Expanded(
              child: SizedBox(
                height: 48,
                child: OutlinedButton(
                  onPressed: _reset,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.ink,
                    side: const BorderSide(color: AppColors.glassBorder),
                    backgroundColor: AppColors.glass,
                    shape: const StadiumBorder(),
                  ),
                  child: const Text('Reset'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _proses,
                  child: const Text('Proses Diagnosis'),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
