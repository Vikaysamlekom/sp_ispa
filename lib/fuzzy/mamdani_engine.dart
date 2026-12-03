import 'dart:math' as math;

import 'package:sp_ispa/core/constants.dart';
import 'package:sp_ispa/data/diseases.dart';
import 'package:sp_ispa/data/rules.dart';
import 'package:sp_ispa/fuzzy/membership.dart';
import 'package:sp_ispa/models/consultation_input.dart';
import 'package:sp_ispa/models/diagnosis_result.dart';

/// Mesin inferensi Mamdani (max-min).
class MamdaniEngine {
  MamdaniEngine({List<FuzzyRule>? aturan}) : rules = aturan ?? defaultRules;

  final List<FuzzyRule> rules;

  /// Implikasi AND = MIN dari derajat keanggotaan anteseden.
  /// (Untuk OR, aturan dipecah menjadi beberapa aturan AND.)
  double firingStrength(FuzzyRule rule, ConsultationInput input) {
    if (rule.kondisi.isEmpty) return 0.0;
    double alpha = 1.0;
    for (final RuleCondition c in rule.kondisi) {
      final double mu = derajatKeanggotaan(c.variabel, c.himpunan, input);
      alpha = math.min(alpha, mu);
    }
    return alpha;
  }

  DiagnosisResult diagnose(ConsultationInput input) {
    final List<String> errors = input.validate();
    if (errors.isNotEmpty) {
      throw ArgumentError('Input tidak valid: ${errors.join(' ')}');
    }

    final List<DiseaseScore> hasil = <DiseaseScore>[];

    for (final Disease disease in diseases) {
      final List<FuzzyRule> aturanPenyakit = rules
          .where((FuzzyRule r) => r.penyakit == disease.id)
          .toList(growable: false);

      // Firing strength dihitung sekali per aturan, dipakai ulang saat agregasi.
      final List<({FuzzyRule rule, double alpha})> aktif = <({
        FuzzyRule rule,
        double alpha,
      })>[
        for (final FuzzyRule r in aturanPenyakit)
          (rule: r, alpha: firingStrength(r, input)),
      ];

      // Komposisi aturan = MAX dari kekuatan aturan.
      double inferensi = 0.0;
      for (final a in aktif) {
        inferensi = math.max(inferensi, a.alpha);
      }

      // Implikasi MIN: konsekuen dipotong sebesar alpha, lalu diagregasi MAX.
      double aggregated(double y) {
        double mu = 0.0;
        for (final a in aktif) {
          final double terpotong =
              math.min(a.alpha, keanggotaanOutput(a.rule.keluaran, y));
          mu = math.max(mu, terpotong);
        }
        return mu;
      }

      final double centroid = defuzzifikasiCentroid(aggregated);

      hasil.add(
        DiseaseScore(
          disease: disease,
          inference: inferensi,
          kedekatan: KedekatanFormula.dariInferensi(inferensi),
          kecocokan: centroid,
        ),
      );
    }

    return DiagnosisResult(hasil);
  }
}
