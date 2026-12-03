import 'package:sp_ispa/data/diseases.dart';

/// Skor satu penyakit.
class DiseaseScore {
  const DiseaseScore({
    required this.disease,
    required this.inference,
    required this.kedekatan,
    required this.kecocokan,
  });

  final Disease disease;

  /// Nilai inferensi = firing strength aturan terkuat (0..1).
  final double inference;

  /// Nilai kedekatan (0..1). Makin kecil = makin dekat dengan gejala.
  final double kedekatan;

  /// Hasil defuzzifikasi centroid pada skala 0..100.
  final double kecocokan;

  /// Kecocokan diskalakan ke 0..1.
  double get kecocokan01 => kecocokan / 100.0;
}

class DiagnosisResult {
  DiagnosisResult(List<DiseaseScore> scores)
      : scores = List<DiseaseScore>.unmodifiable(scores),
        sorted = List<DiseaseScore>.unmodifiable(_urutkan(scores));

  final List<DiseaseScore> scores;

  /// Diurutkan dari kedekatan TERKECIL ke terbesar.
  final List<DiseaseScore> sorted;

  static List<DiseaseScore> _urutkan(List<DiseaseScore> scores) {
    final List<DiseaseScore> urut = List<DiseaseScore>.from(scores);
    urut.sort(
      (DiseaseScore a, DiseaseScore b) => a.kedekatan.compareTo(b.kedekatan),
    );
    return urut;
  }

  DiseaseScore get palingDekat => sorted.first;

  /// Nilai inferensi penyakit teratas (contoh jurnal: 0,25).
  double get nilaiInferensi => palingDekat.inference;

  /// Kedekatan penyakit teratas (contoh jurnal: 0,5).
  double get nilaiKedekatan => palingDekat.kedekatan;
}
