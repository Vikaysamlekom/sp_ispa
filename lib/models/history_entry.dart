import 'dart:convert';

/// Satu baris riwayat konsultasi lokal.
class HistoryEntry {
  const HistoryEntry({
    required this.waktu,
    required this.penyakit,
    required this.kedekatan,
    required this.inferensi,
  });

  final DateTime waktu;
  final String penyakit;
  final double kedekatan;
  final double inferensi;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'waktu': waktu.toIso8601String(),
        'penyakit': penyakit,
        'kedekatan': kedekatan,
        'inferensi': inferensi,
      };

  factory HistoryEntry.fromJson(Map<String, dynamic> json) => HistoryEntry(
        waktu: DateTime.parse(json['waktu'] as String),
        penyakit: json['penyakit'] as String,
        kedekatan: (json['kedekatan'] as num).toDouble(),
        inferensi: (json['inferensi'] as num).toDouble(),
      );

  String encode() => jsonEncode(toJson());

  factory HistoryEntry.decode(String raw) =>
      HistoryEntry.fromJson(jsonDecode(raw) as Map<String, dynamic>);
}
