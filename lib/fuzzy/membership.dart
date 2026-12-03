import 'package:sp_ispa/core/constants.dart';
import 'package:sp_ispa/data/symptoms.dart';
import 'package:sp_ispa/models/consultation_input.dart';

/// Label himpunan fuzzy. Gejala Ya/Tidak = 1 atau 0.
class Himpunan {
  Himpunan._();

  static const String rendah = 'rendah';
  static const String sedang = 'sedang';
  static const String tinggi = 'tinggi';
  static const String ya = 'ya';
  static const String tidak = 'tidak';
}

/// Fungsi linear turun: 1 sebelum [a], turun ke 0 di [b].
double linearTurun(double x, double a, double b) {
  if (a == b) return x <= a ? 1.0 : 0.0;
  if (x <= a) return 1.0;
  if (x >= b) return 0.0;
  return ((b - x) / (b - a)).clamp(0.0, 1.0);
}

/// Fungsi linear naik: 0 sebelum [a], naik ke 1 di [b].
double linearNaik(double x, double a, double b) {
  if (a == b) return x >= b ? 1.0 : 0.0;
  if (x <= a) return 0.0;
  if (x >= b) return 1.0;
  return ((x - a) / (b - a)).clamp(0.0, 1.0);
}

/// Fungsi segitiga dengan titik [a], puncak [b], titik [c].
double segitiga(double x, double a, double b, double c) {
  if (x <= a || x >= c) return 0.0;
  if (x == b) return 1.0;
  if (x < b) return ((x - a) / (b - a)).clamp(0.0, 1.0);
  return ((c - x) / (c - b)).clamp(0.0, 1.0);
}

/// Derajat keanggotaan anteseden untuk satu variabel.
double derajatKeanggotaan(
  String variabel,
  String himpunan,
  ConsultationInput input,
) {
  switch (variabel) {
    case SymptomKeys.suhu:
      final double x = input.temperature ?? 0.0;
      switch (himpunan) {
        case Himpunan.rendah:
          return linearTurun(
            x,
            FuzzyParams.suhuRendahA,
            FuzzyParams.suhuRendahB,
          );
        case Himpunan.sedang:
          return segitiga(
            x,
            FuzzyParams.suhuSedangA,
            FuzzyParams.suhuSedangB,
            FuzzyParams.suhuSedangC,
          );
        case Himpunan.tinggi:
          return linearNaik(
            x,
            FuzzyParams.suhuTinggiA,
            FuzzyParams.suhuTinggiB,
          );
      }
      return 0.0;

    case SymptomKeys.batuk:
      final double x = input.coughPerMinute ?? 0.0;
      switch (himpunan) {
        case Himpunan.rendah:
          return linearTurun(
            x,
            FuzzyParams.batukRendahA,
            FuzzyParams.batukRendahB,
          );
        case Himpunan.sedang:
          return segitiga(
            x,
            FuzzyParams.batukSedangA,
            FuzzyParams.batukSedangB,
            FuzzyParams.batukSedangC,
          );
        case Himpunan.tinggi:
          return linearNaik(
            x,
            FuzzyParams.batukTinggiA,
            FuzzyParams.batukTinggiB,
          );
      }
      return 0.0;

    default:
      // Gejala Ya/Tidak = 1 atau 0.
      final bool jawab = input.answers[variabel] ?? false;
      if (himpunan == Himpunan.ya) return jawab ? 1.0 : 0.0;
      if (himpunan == Himpunan.tidak) return jawab ? 0.0 : 1.0;
      return 0.0;
  }
}

/// Keanggotaan himpunan output "kecocokan" pada domain 0..100.
double keanggotaanOutput(String himpunan, double y) {
  switch (himpunan) {
    case Himpunan.rendah:
      return linearTurun(y, FuzzyParams.outputRendahA, FuzzyParams.outputRendahB);
    case Himpunan.sedang:
      return segitiga(
        y,
        FuzzyParams.outputSedangA,
        FuzzyParams.outputSedangB,
        FuzzyParams.outputSedangC,
      );
    case Himpunan.tinggi:
      return linearNaik(y, FuzzyParams.outputTinggiA, FuzzyParams.outputTinggiB);
    default:
      return 0.0;
  }
}

/// Defuzzifikasi centroid: y* = Σ(y·µ(y)) / Σµ(y).
/// Diskretisasi 0..100 dengan langkah 0.1.
double defuzzifikasiCentroid(double Function(double y) mu) {
  double pembilang = 0.0;
  double penyebut = 0.0;
  const int langkahCount = FuzzyParams.defuzzLangkahCount;

  for (int i = 0; i <= langkahCount; i++) {
    final double y = FuzzyParams.defuzzMin + i * FuzzyParams.defuzzStep;
    final double m = mu(y).clamp(0.0, 1.0);
    pembilang += y * m;
    penyebut += m;
  }
  if (penyebut == 0.0) return 0.0;
  return pembilang / penyebut;
}
