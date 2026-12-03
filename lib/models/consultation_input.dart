import 'package:sp_ispa/core/constants.dart';
import 'package:sp_ispa/data/symptoms.dart';

/// Input form konsultasi. Null berarti belum diisi.
class ConsultationInput {
  const ConsultationInput({
    this.temperature,
    this.coughPerMinute,
    this.answers = const <String, bool>{},
  });

  final double? temperature;
  final double? coughPerMinute;
  final Map<String, bool> answers;

  static const ConsultationInput empty = ConsultationInput();

  bool get hasTemperature => temperature != null;
  bool get hasCough => coughPerMinute != null;

  bool hasAnswer(String symptomId) => answers.containsKey(symptomId);

  /// Banyak pertanyaan yang sudah diisi (0..13).
  int get filledCount {
    int n = 0;
    if (hasTemperature) n++;
    if (hasCough) n++;
    for (final Symptom s in yesNoSymptoms) {
      if (hasAnswer(s.id)) n++;
    }
    return n;
  }

  ConsultationInput copyWith({
    double? temperature,
    double? coughPerMinute,
    Map<String, bool>? answers,
  }) {
    return ConsultationInput(
      temperature: temperature ?? this.temperature,
      coughPerMinute: coughPerMinute ?? this.coughPerMinute,
      answers: answers ?? this.answers,
    );
  }

  ConsultationInput withNumeric({
    String? variable,
    double? value,
  }) {
    if (variable == SymptomKeys.suhu) {
      return copyWith(temperature: value);
    }
    if (variable == SymptomKeys.batuk) {
      return copyWith(coughPerMinute: value);
    }
    return this;
  }

  ConsultationInput withAnswer(String symptomId, bool value) {
    final Map<String, bool> next = Map<String, bool>.from(answers);
    next[symptomId] = value;
    return copyWith(answers: next);
  }

  /// Pesan error berbahasa Indonesia. Kosong jika valid.
  List<String> validate() {
    final List<String> errors = <String>[];

    if (temperature == null) {
      errors.add('Suhu tubuh wajib diisi.');
    } else if (temperature! < AppLimits.suhuMin ||
        temperature! > AppLimits.suhuMax) {
      errors.add('Suhu tubuh harus antara 35 °C sampai 42 °C.');
    }

    if (coughPerMinute == null) {
      errors.add('Frekuensi batuk wajib diisi.');
    } else if (coughPerMinute! < AppLimits.batukMin ||
        coughPerMinute! > AppLimits.batukMax) {
      errors.add('Frekuensi batuk harus antara 0 sampai 60 kali per menit.');
    }

    for (final Symptom s in yesNoSymptoms) {
      if (!hasAnswer(s.id)) {
        errors.add('Jawaban "${s.label}" wajib diisi.');
      }
    }
    return errors;
  }
}
