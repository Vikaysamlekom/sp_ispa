import 'package:sp_ispa/data/diseases.dart';

/// Saran penanganan WAJIB diisi pakar. Jangan mengarang obat/dosis.
const Map<String, String> treatments = <String, String>{
  DiseaseKeys.commonCold: '[SARAN PENANGANAN DARI PAKAR]',
  DiseaseKeys.sinusitis: '[SARAN PENANGANAN DARI PAKAR]',
  DiseaseKeys.faringitis: '[SARAN PENANGANAN DARI PAKAR]',
  DiseaseKeys.laringitis: '[SARAN PENANGANAN DARI PAKAR]',
  DiseaseKeys.bronkitis: '[SARAN PENANGANAN DARI PAKAR]',
  DiseaseKeys.pneumonia: '[SARAN PENANGANAN DARI PAKAR]',
};

String saranFor(String diseaseId) =>
    treatments[diseaseId] ?? '[SARAN PENANGANAN DARI PAKAR]';
