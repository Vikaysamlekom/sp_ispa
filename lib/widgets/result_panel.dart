import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sp_ispa/core/theme.dart';
import 'package:sp_ispa/data/treatments.dart';
import 'package:sp_ispa/models/diagnosis_result.dart';
import 'package:sp_ispa/providers/app_providers.dart';
import 'package:sp_ispa/widgets/bar_chart.dart';
import 'package:sp_ispa/widgets/glass_card.dart';

/// Panel hasil dipakai di layar Hasil (mobile) dan kolom kanan (web).
class ResultPanel extends ConsumerWidget {
  const ResultPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final DiagnosisResult? hasil = ref.watch(resultProvider);
    if (hasil == null) {
      return GlassCard(
        child: SizedBox(
          height: 220,
          child: Center(
            child: Text(
              'Hasil akan muncul di sini setelah Proses Diagnosis.',
              style: AppText.body,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final DiseaseScore teratas = hasil.palingDekat;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(AppRadius.cardLarge),
            boxShadow: AppElevation.glass,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Penyakit paling dekat',
                style: AppText.caption.copyWith(color: AppColors.white),
              ),
              const SizedBox(height: 8),
              Text(teratas.disease.name, style: AppText.onHero),
              const SizedBox(height: 16),
              Text(
                'Nilai kedekatan ${teratas.kedekatan.toStringAsFixed(2)}  ·  '
                'Nilai inferensi ${teratas.inference.toStringAsFixed(2)}',
                style: AppText.caption.copyWith(color: AppColors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        RepaintBoundary(child: GlassCard(child: KedekatanBarChart(result: hasil))),
        const SizedBox(height: 16),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Penanganan', style: AppText.title),
              const SizedBox(height: 10),
              Text(
                saranFor(teratas.disease.id),
                style: AppText.body,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Sistem ini tidak menggantikan dokter.',
          style: AppText.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
