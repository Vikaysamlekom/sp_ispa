import 'package:flutter_test/flutter_test.dart';
import 'package:sp_ispa/core/constants.dart';
import 'package:sp_ispa/data/diseases.dart';
import 'package:sp_ispa/data/rules.dart';
import 'package:sp_ispa/data/symptoms.dart';
import 'package:sp_ispa/fuzzy/mamdani_engine.dart';
import 'package:sp_ispa/fuzzy/membership.dart';
import 'package:sp_ispa/models/consultation_input.dart';
import 'package:sp_ispa/models/diagnosis_result.dart';

ConsultationInput inputUjiPneumonia() {
  const Set<String> ya = <String>{
    SymptomKeys.berdahak,
    SymptomKeys.sesakNafas,
    SymptomKeys.nyeriDada,
  };
  final Map<String, bool> jawaban = <String, bool>{
    for (final Symptom s in yesNoSymptoms) s.id: ya.contains(s.id),
  };
  return ConsultationInput(
    temperature: 40,
    coughPerMinute: 12,
    answers: jawaban,
  );
}

void main() {
  final MamdaniEngine engine = MamdaniEngine();

  group('fungsi keanggotaan', () {
    test('suhu 40 °C -> tinggi = 1', () {
      expect(
        derajatKeanggotaan(SymptomKeys.suhu, Himpunan.tinggi, inputUjiPneumonia()),
        closeTo(1.0, 1e-9),
      );
    });

    test('batuk 12/menit -> sedang = 0,5 dan tinggi = 0,4', () {
      final ConsultationInput input = inputUjiPneumonia();
      expect(
        derajatKeanggotaan(SymptomKeys.batuk, Himpunan.sedang, input),
        closeTo(0.5, 1e-9),
      );
      expect(
        derajatKeanggotaan(SymptomKeys.batuk, Himpunan.tinggi, input),
        closeTo(0.4, 1e-9),
      );
    });

    test('gejala Ya/Tidak bernilai 1 atau 0', () {
      final ConsultationInput input = inputUjiPneumonia();
      expect(
        derajatKeanggotaan(SymptomKeys.sesakNafas, Himpunan.ya, input),
        1.0,
      );
      expect(
        derajatKeanggotaan(SymptomKeys.bersin, Himpunan.ya, input),
        0.0,
      );
      expect(
        derajatKeanggotaan(SymptomKeys.bersin, Himpunan.tidak, input),
        1.0,
      );
    });
  });

  group('inferensi Mamdani', () {
    test('firing strength R1 = 0,5', () {
      final FuzzyRule r1 = rules.firstWhere((FuzzyRule r) => r.id == 'R1');
      expect(engine.firingStrength(r1, inputUjiPneumonia()), closeTo(0.5, 1e-9));
    });

    test('centroid kecocokan pneumonia sekitar 78,55', () {
      final DiagnosisResult result = engine.diagnose(inputUjiPneumonia());
      final DiseaseScore pneumonia = result.scores.firstWhere(
        (DiseaseScore s) => s.disease.id == DiseaseKeys.pneumonia,
      );
      expect(pneumonia.kecocokan, closeTo(78.55, 0.3));
      expect(pneumonia.kecocokan01, closeTo(0.7855, 0.003));
    });

    test('pneumonia menjadi hasil utama (kedekatan terkecil = 0,5)', () {
      final DiagnosisResult result = engine.diagnose(inputUjiPneumonia());
      expect(result.palingDekat.disease.id, DiseaseKeys.pneumonia);
      expect(result.nilaiInferensi, closeTo(0.5, 1e-9));
      expect(result.nilaiKedekatan, closeTo(0.5, 1e-9));
    });

    test('hasil diurutkan dari kedekatan kecil ke besar', () {
      final DiagnosisResult result = engine.diagnose(inputUjiPneumonia());
      for (int i = 1; i < result.sorted.length; i++) {
        expect(
          result.sorted[i - 1].kedekatan,
          lessThanOrEqualTo(result.sorted[i].kedekatan),
        );
      }
      expect(result.sorted.length, 6);
    });

    test('inferensi 0,25 menghasilkan kedekatan 0,75 (contoh jurnal)', () {
      expect(KedekatanFormula.dariInferensi(0.25), closeTo(0.75, 1e-9));
      expect(KedekatanFormula.dariInferensi(0.5), closeTo(0.5, 1e-9));
    });
  });

  group('validasi', () {
    test('form kosong menghasilkan 13 pesan berbahasa Indonesia', () {
      final List<String> errors = ConsultationInput.empty.validate();
      expect(errors.length, 13);
      expect(errors, contains('Suhu tubuh wajib diisi.'));
      expect(errors, contains('Frekuensi batuk wajib diisi.'));
      expect(errors.firstWhere((String e) => e.contains('bersin')),
          'Jawaban "Bersin-bersin" wajib diisi.');
    });

    test('suhu dan batuk di luar rentang ditolak', () {
      final ConsultationInput input = ConsultationInput(
        temperature: 43,
        coughPerMinute: 61,
        answers: inputUjiPneumonia().answers,
      );
      final List<String> errors = input.validate();
      expect(
        errors,
        contains('Suhu tubuh harus antara 35 °C sampai 42 °C.'),
      );
      expect(
        errors,
        contains('Frekuensi batuk harus antara 0 sampai 60 kali per menit.'),
      );
    });

    test('mesin menolak input tidak valid', () {
      expect(
        () => engine.diagnose(ConsultationInput.empty),
        throwsArgumentError,
      );
    });
  });
}
