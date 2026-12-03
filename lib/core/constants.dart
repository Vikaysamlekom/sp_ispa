/// Parameter yang bisa diganti pakar.
///
/// Semua angka di bawah adalah PARAMETER AWAL (asumsi sementara).
/// Tandai "validasi dengan pakar" sebelum dipakai secara klinis.
class FuzzyParams {
  FuzzyParams._();

  // Suhu tubuh (°C) — validasi dengan pakar
  static const double suhuRendahA = 36.5;
  static const double suhuRendahB = 37.5;
  static const double suhuSedangA = 37.0;
  static const double suhuSedangB = 38.5;
  static const double suhuSedangC = 40.0;
  static const double suhuTinggiA = 38.5;
  static const double suhuTinggiB = 40.0;

  // Frekuensi batuk (kali/menit) — validasi dengan pakar
  static const double batukRendahA = 4.0;
  static const double batukRendahB = 8.0;
  static const double batukSedangA = 6.0;
  static const double batukSedangB = 10.0;
  static const double batukSedangC = 14.0;
  static const double batukTinggiA = 10.0;
  static const double batukTinggiB = 15.0;

  // Output kecocokan per penyakit (skala 0-100) — validasi dengan pakar
  static const double outputRendahA = 20.0;
  static const double outputRendahB = 50.0;
  static const double outputSedangA = 30.0;
  static const double outputSedangB = 50.0;
  static const double outputSedangC = 70.0;
  static const double outputTinggiA = 50.0;
  static const double outputTinggiB = 80.0;

  // Defuzzifikasi centroid — diskretisasi 0..100 langkah 0.1 (1001 titik)
  static const int defuzzLangkahCount = 1000;
  static const double defuzzMin = 0.0;
  static const double defuzzMax = 100.0;
  static const double defuzzStep = 0.1;
}

class AppLimits {
  AppLimits._();

  static const double suhuMin = 35.0;
  static const double suhuMax = 42.0;
  static const double batukMin = 0.0;
  static const double batukMax = 60.0;
}

/// Cara menghitung "nilai kedekatan" (jurnal: nilai terkecil = paling cocok).
///
/// Rumus ini TIDAK membalik skor. Turunan dari contoh jurnal:
///   inferensi 0,25 -> kedekatan 0,75
///   inferensi 0,50 -> kedekatan 0,50 (Pneumonia terpilih)
///
/// Nilai inferensi = kekuatan aturan terkuat untuk suatu penyakit
/// (MIN anteseden, MAX lintas aturan).
class KedekatanFormula {
  KedekatanFormula._();

  static double dariInferensi(double inferensi) {
    return (1.0 - inferensi).clamp(0.0, 1.0);
  }
}

class DemoFlags {
  DemoFlags._();

  /// Label "Contoh data" muncul pada grafik hanya saat mode demo.
  /// Aturan dan penanganan memang placeholder, maka default = true.
  static const bool contohData = true;
}
