/// 13 pertanyaan konsultasi (sumber: jurnal, Tabel 1).
/// Teks pertanyaan tidak diubah.
class SymptomKeys {
  SymptomKeys._();

  static const String suhu = 'suhu';
  static const String batuk = 'batuk';
  static const String nyeriKepala = 'nyeri_kepala';
  static const String nyeriMenelan = 'nyeri_menelan';
  static const String sekretKentalBerbau = 'sekret_kental_berbau';
  static const String pegalPegal = 'pegal_pegal';
  static const String bersin = 'bersin';
  static const String berdahak = 'tenggorokan_berdahak';
  static const String mual = 'mual';
  static const String suaraSerak = 'suara_serak';
  static const String hidungTersumbat = 'hidung_tersumbat';
  static const String sesakNafas = 'sesak_nafas';
  static const String nyeriDada = 'nyeri_dada';
}

class Symptom {
  const Symptom({
    required this.id,
    required this.label,
    required this.question,
    this.numeric = false,
    this.unit,
  });

  final String id;
  final String label;
  final String question;
  final bool numeric;
  final String? unit;
}

const List<Symptom> symptoms = <Symptom>[
  Symptom(
    id: SymptomKeys.suhu,
    label: 'Suhu tubuh',
    question: 'Berapa suhu tubuh anda ketika merasakan demam?',
    numeric: true,
    unit: '°C',
  ),
  Symptom(
    id: SymptomKeys.batuk,
    label: 'Frekuensi batuk',
    question: 'Berapa kali anda merasakan batuk dalam satu menit?',
    numeric: true,
    unit: 'kali/menit',
  ),
  Symptom(
    id: SymptomKeys.nyeriKepala,
    label: 'Nyeri kepala',
    question: 'Apakah anda merasakan nyeri di bagian kepala?',
  ),
  Symptom(
    id: SymptomKeys.nyeriMenelan,
    label: 'Nyeri saat menelan',
    question: 'Apakah anda merasakan nyeri saat menelan?',
  ),
  Symptom(
    id: SymptomKeys.sekretKentalBerbau,
    label: 'Sekret kental dan berbau',
    question: 'Apakah sekret anda kental dan berbau?',
  ),
  Symptom(
    id: SymptomKeys.pegalPegal,
    label: 'Pegal-pegal',
    question: 'Apakah anda merasakan pegal-pegal?',
  ),
  Symptom(
    id: SymptomKeys.bersin,
    label: 'Bersin-bersin',
    question: 'Apakah anda merasakan bersin-bersin?',
  ),
  Symptom(
    id: SymptomKeys.berdahak,
    label: 'Tenggorokan berdahak',
    question: 'Apakah tenggorokan anda terasa berdahak?',
  ),
  Symptom(
    id: SymptomKeys.mual,
    label: 'Mual',
    question: 'Apakah anda merasakan mual?',
  ),
  Symptom(
    id: SymptomKeys.suaraSerak,
    label: 'Suara serak',
    question: 'Apakah suara anda serak?',
  ),
  Symptom(
    id: SymptomKeys.hidungTersumbat,
    label: 'Hidung tersumbat',
    question: 'Apakah hidung anda terasa tersumbat?',
  ),
  Symptom(
    id: SymptomKeys.sesakNafas,
    label: 'Sesak nafas',
    question: 'Apakah anda merasakan sesak nafas?',
  ),
  Symptom(
    id: SymptomKeys.nyeriDada,
    label: 'Sakit pada dada',
    question: 'Apakah anda merasakan sakit pada bagian dada?',
  ),
];

/// Hanya gejala Ya/Tidak (nomor 3-13).
List<Symptom> get yesNoSymptoms =>
    symptoms.where((Symptom s) => !s.numeric).toList(growable: false);
