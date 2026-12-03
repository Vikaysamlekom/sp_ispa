/// Enam penyakit yang dikenali sistem (sumber: jurnal).
class DiseaseKeys {
  DiseaseKeys._();

  static const String commonCold = 'common_cold';
  static const String sinusitis = 'sinusitis';
  static const String faringitis = 'faringitis';
  static const String laringitis = 'laringitis';
  static const String bronkitis = 'bronkitis';
  static const String pneumonia = 'pneumonia';
}

class Disease {
  const Disease({
    required this.id,
    required this.name,
    required this.nameId,
  });

  final String id;
  final String name;
  final String nameId;
}

const List<Disease> diseases = <Disease>[
  Disease(id: DiseaseKeys.commonCold, name: 'Common cold', nameId: 'Pilek'),
  Disease(id: DiseaseKeys.sinusitis, name: 'Sinusitis', nameId: 'Sinusitis'),
  Disease(id: DiseaseKeys.faringitis, name: 'Faringitis', nameId: 'Faringitis'),
  Disease(id: DiseaseKeys.laringitis, name: 'Laringitis', nameId: 'Laringitis'),
  Disease(id: DiseaseKeys.bronkitis, name: 'Bronkitis', nameId: 'Bronkitis'),
  Disease(id: DiseaseKeys.pneumonia, name: 'Pneumonia', nameId: 'Pneumonia'),
];

Disease? diseaseById(String id) {
  for (final Disease d in diseases) {
    if (d.id == id) return d;
  }
  return null;
}
