import 'package:sp_ispa/data/diseases.dart';
import 'package:sp_ispa/data/symptoms.dart';
import 'package:sp_ispa/fuzzy/membership.dart';

/// Satu kondisi anteseden: variabel + himpunan.
class RuleCondition {
  const RuleCondition(this.variabel, this.himpunan);

  final String variabel;
  final String himpunan;

  @override
  String toString() => '$variabel = $himpunan';
}

/// Aturan Mamdani: kondisi (AND) -> keluaran.
class FuzzyRule {
  const FuzzyRule({
    required this.id,
    required this.penyakit,
    required this.kondisi,
    required this.keluaran,
    required this.catatan,
  });

  final String id;
  final String penyakit;
  final List<RuleCondition> kondisi;
  final String keluaran;
  final String catatan;
}

const String _label = '[ATURAN CONTOH - VALIDASI PAKAR]';

/// Aturan bawaan mesin. Bukan `const` supaya bisa dipakai sebagai nilai awal.
final List<FuzzyRule> defaultRules = rules;

/// Basis aturan placeholder. Ganti seluruh isi dengan aturan pakar.
const List<FuzzyRule> rules = <FuzzyRule>[
  // Pneumonia — R1 adalah aturan uji: firing strength = 0,5.
  FuzzyRule(
    id: 'R1',
    penyakit: DiseaseKeys.pneumonia,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.suhu, Himpunan.tinggi),
      RuleCondition(SymptomKeys.batuk, Himpunan.sedang),
      RuleCondition(SymptomKeys.berdahak, Himpunan.ya),
      RuleCondition(SymptomKeys.sesakNafas, Himpunan.ya),
      RuleCondition(SymptomKeys.nyeriDada, Himpunan.ya),
    ],
    keluaran: Himpunan.tinggi,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R2',
    penyakit: DiseaseKeys.pneumonia,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.batuk, Himpunan.tinggi),
      RuleCondition(SymptomKeys.sesakNafas, Himpunan.ya),
      RuleCondition(SymptomKeys.nyeriDada, Himpunan.ya),
    ],
    keluaran: Himpunan.tinggi,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R3',
    penyakit: DiseaseKeys.pneumonia,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.suhu, Himpunan.tinggi),
      RuleCondition(SymptomKeys.berdahak, Himpunan.ya),
      RuleCondition(SymptomKeys.nyeriDada, Himpunan.ya),
      RuleCondition(SymptomKeys.mual, Himpunan.ya),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),

  // Bronkitis
  FuzzyRule(
    id: 'R4',
    penyakit: DiseaseKeys.bronkitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.berdahak, Himpunan.ya),
      RuleCondition(SymptomKeys.batuk, Himpunan.sedang),
      RuleCondition(SymptomKeys.suhu, Himpunan.sedang),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R5',
    penyakit: DiseaseKeys.bronkitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.berdahak, Himpunan.ya),
      RuleCondition(SymptomKeys.batuk, Himpunan.tinggi),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R6',
    penyakit: DiseaseKeys.bronkitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.batuk, Himpunan.tinggi),
      RuleCondition(SymptomKeys.pegalPegal, Himpunan.ya),
    ],
    keluaran: Himpunan.rendah,
    catatan: _label,
  ),

  // Common cold
  FuzzyRule(
    id: 'R7',
    penyakit: DiseaseKeys.commonCold,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.bersin, Himpunan.ya),
      RuleCondition(SymptomKeys.hidungTersumbat, Himpunan.ya),
      RuleCondition(SymptomKeys.suhu, Himpunan.rendah),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R8',
    penyakit: DiseaseKeys.commonCold,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.hidungTersumbat, Himpunan.ya),
      RuleCondition(SymptomKeys.batuk, Himpunan.rendah),
    ],
    keluaran: Himpunan.rendah,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R9',
    penyakit: DiseaseKeys.commonCold,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.nyeriKepala, Himpunan.ya),
      RuleCondition(SymptomKeys.bersin, Himpunan.ya),
    ],
    keluaran: Himpunan.rendah,
    catatan: _label,
  ),

  // Sinusitis
  FuzzyRule(
    id: 'R10',
    penyakit: DiseaseKeys.sinusitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.nyeriKepala, Himpunan.ya),
      RuleCondition(SymptomKeys.sekretKentalBerbau, Himpunan.ya),
      RuleCondition(SymptomKeys.hidungTersumbat, Himpunan.ya),
    ],
    keluaran: Himpunan.tinggi,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R11',
    penyakit: DiseaseKeys.sinusitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.nyeriKepala, Himpunan.ya),
      RuleCondition(SymptomKeys.suhu, Himpunan.sedang),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R12',
    penyakit: DiseaseKeys.sinusitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.sekretKentalBerbau, Himpunan.ya),
      RuleCondition(SymptomKeys.hidungTersumbat, Himpunan.ya),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),

  // Faringitis
  FuzzyRule(
    id: 'R13',
    penyakit: DiseaseKeys.faringitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.nyeriMenelan, Himpunan.ya),
      RuleCondition(SymptomKeys.suhu, Himpunan.tinggi),
      RuleCondition(SymptomKeys.batuk, Himpunan.sedang),
    ],
    keluaran: Himpunan.tinggi,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R14',
    penyakit: DiseaseKeys.faringitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.nyeriMenelan, Himpunan.ya),
      RuleCondition(SymptomKeys.berdahak, Himpunan.ya),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R15',
    penyakit: DiseaseKeys.faringitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.nyeriMenelan, Himpunan.ya),
      RuleCondition(SymptomKeys.suhu, Himpunan.sedang),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),

  // Laringitis
  FuzzyRule(
    id: 'R16',
    penyakit: DiseaseKeys.laringitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.suaraSerak, Himpunan.ya),
      RuleCondition(SymptomKeys.batuk, Himpunan.tinggi),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R17',
    penyakit: DiseaseKeys.laringitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.suaraSerak, Himpunan.ya),
      RuleCondition(SymptomKeys.berdahak, Himpunan.ya),
    ],
    keluaran: Himpunan.sedang,
    catatan: _label,
  ),
  FuzzyRule(
    id: 'R18',
    penyakit: DiseaseKeys.laringitis,
    kondisi: <RuleCondition>[
      RuleCondition(SymptomKeys.suaraSerak, Himpunan.ya),
      RuleCondition(SymptomKeys.suhu, Himpunan.sedang),
    ],
    keluaran: Himpunan.rendah,
    catatan: _label,
  ),
];
