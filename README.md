# SP ISPA

Sistem pakar diagnosa Infeksi Saluran Pernafasan Akut (ISPA) dengan logika fuzzy
metode **Mamdani**. Satu codebase Flutter menghasilkan aplikasi **web** dan
**APK Android**. Bahasa antarmuka: Indonesia.

Acuan: Eriz Pramuditya Wiweka, Universitas Tanjungpura — *"Sistem Pakar Diagnosa
ISPA Menggunakan Logika Fuzzy"*. Alur, 13 pertanyaan, dan 6 penyakit mengikuti
jurnal tersebut.

> **Disclaimer:** Sistem ini tidak menggantikan dokter. Seluruh parameter,
> aturan, dan saran penanganan masih berupa placeholder dan wajib divalidasi
> pakar sebelum digunakan secara klinis.

## Menjalankan

```bash
flutter pub get
flutter test
flutter run -d chrome
flutter build web
flutter build apk --release
```

Hasil build: `build/web` dan `build/app/outputs/flutter-apk/app-release.apk`.

> Catatan lingkungan: `android/gradle.properties` menonaktifkan
> `kotlin.incremental` karena cache inkremental Kotlin gagal ketika pub cache
> berada di drive `C:` sementara proyek di drive `E:`. Jika proyek dipindah ke
> drive yang sama dengan pub cache, baris ini boleh dihapus.

## Membaca hasil

- Aplikasi menghitung **nilai inferensi** tiap penyakit (0–1), yaitu kekuatan
  aturan terkuat: `MIN` dari anteseden, lalu `MAX` lintas aturan.
- **Nilai kedekatan** = `1 − inferensi`, pada skala 0–1.
- Sesuai jurnal, **nilai kedekatan terkecil = penyakit paling dekat** dengan
  gejala. Skor **tidak dibalik**. Daftar diurutkan dari terkecil ke terbesar.
- Contoh jurnal: inferensi `0,25` → kedekatan `0,75`; Pneumonia inferensi `0,50`
  → kedekatan `0,50` dan terpilih.
- Grafik batang menampilkan keterangan *"Semakin kecil nilai, semakin dekat
  dengan gejala Anda"* serta penanda **Paling dekat** pada batang terkecil.

## Mengganti data (semua mudah dicari)

| Yang diganti | File | Catatan |
|---|---|---|
| Parameter keanggotaan suhu, batuk, output, langkah defuzzifikasi | `lib/core/constants.dart` → `FuzzyParams` | Tiap angka diberi komentar `validasi dengan pakar` |
| Batas validasi form (35–42 °C, 0–60 batuk) | `lib/core/constants.dart` → `AppLimits` | Pesan error ada di `lib/models/consultation_input.dart` |
| Rumus kedekatan | `lib/core/constants.dart` → `KedekatanFormula` | Default: `1 − inferensi` |
| 13 pertanyaan | `lib/data/symptoms.dart` | Teks diambil persis dari jurnal |
| 6 penyakit | `lib/data/diseases.dart` | — |
| Basis aturan | `lib/data/rules.dart` | 2–3 aturan per penyakit, semua berlabel `[ATURAN CONTOH - VALIDASI PAKAR]` |
| Saran penanganan | `lib/data/treatments.dart` | Isi placeholder `[SARAN PENANGANAN DARI PAKAR]`; jangan mengarang obat/dosis |
| Warna, radius, gaya teks | `lib/core/theme.dart` | Satu sumber untuk seluruh UI |
| Label "Contoh data" pada grafik | `lib/core/constants.dart` → `DemoFlags.contohData` | Set `false` setelah data pakar dipasang |

### Format aturan

```dart
FuzzyRule(
  id: 'R1',
  penyakit: DiseaseKeys.pneumonia,
  kondisi: <RuleCondition>[
    RuleCondition(SymptomKeys.suhu, Himpunan.tinggi),
    RuleCondition(SymptomKeys.batuk, Himpunan.sedang),
    RuleCondition(SymptomKeys.berdahak, Himpunan.ya),
  ],
  keluaran: Himpunan.tinggi,
  catatan: '[ATURAN CONTOH - VALIDASI PAKAR]',
)
```

- `AND` dihitung dengan **MIN**, `OR` dengan memecah aturan menjadi beberapa
  aturan `AND` (komposisi **MAX**).
- Himpunan numerik: `rendah`, `sedang`, `tinggi`. Himpunan gejala: `ya`, `tidak`
  (nilai 1 atau 0).
- Defuzzifikasi: **centroid**, diskretisasi 0–100 dengan langkah 0.1.

## Struktur singkat

```
lib/
  main.dart                 ProviderScope + MaterialApp.router
  core/                     theme, constants, router, responsive
  data/                     diseases, symptoms, rules, treatments
  fuzzy/                    membership, mamdani_engine
  models/                   consultation_input, diagnosis_result, history_entry
  providers/                form, hasil, riwayat (shared_preferences)
  screens/                  home, consultation, result, about, web
  widgets/                  glass_card, glass_input, yes_no_toggle, bar_chart,
                            blur_background, glass_app_bar, bottom_nav,
                            consultation_form, result_panel
test/                       mamdani_engine_test.dart, mobile_flow_test.dart
```

## Riwayat

Riwayat konsultasi disimpan lokal dengan `shared_preferences` (berjalan di web
dan Android). Halaman **Tentang** menampilkan daftar riwayat dan tombol hapus.

## Catatan implementasi

- `dart:ui.ImageFilter` tidak menyediakan matriks warna untuk `BackdropFilter`;
  saturasi 160% diterapkan pada lapisan tiga lingkaran blur di belakang kaca.
- **Performa web:** blur 20 diterapkan **sekali** secara global di
  `BlurBackground`, bukan pada setiap kartu/toggle/input. Ini menurunkan jumlah
  `BackdropFilter` dari ~27 menjadi 1. Lapisan orb dan blur dibungkus
  `RepaintBoundary` agar tidak ikut repaint saat form berubah, dan 11 baris
  gejala digabung dalam satu kartu.
- Tombol ikon memakai `Semantics` + `Tooltip`; area sentuh minimal 44px.
- Web memakai `LayoutBuilder` dengan ambang 900px: di atas itu dua kolom
  (form | hasil), di bawahnya tampilan mobile satu kolom + bottom nav.
