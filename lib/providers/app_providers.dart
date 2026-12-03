import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sp_ispa/fuzzy/mamdani_engine.dart';
import 'package:sp_ispa/models/consultation_input.dart';
import 'package:sp_ispa/models/diagnosis_result.dart';
import 'package:sp_ispa/models/history_entry.dart';

/// Form konsultasi.
final formProvider = NotifierProvider<FormNotifier, ConsultationInput>(
  FormNotifier.new,
);

class FormNotifier extends Notifier<ConsultationInput> {
  @override
  ConsultationInput build() => ConsultationInput.empty;

  void setSuhu(double? value) {
    state = state.copyWith(temperature: value);
  }

  void setBatuk(double? value) {
    state = state.copyWith(coughPerMinute: value);
  }

  void setAnswer(String id, bool value) {
    state = state.withAnswer(id, value);
  }

  void reset() => state = ConsultationInput.empty;
}

/// Hasil diagnosis terakhir.
final resultProvider = NotifierProvider<ResultNotifier, DiagnosisResult?>(
  ResultNotifier.new,
);

class ResultNotifier extends Notifier<DiagnosisResult?> {
  @override
  DiagnosisResult? build() => null;

  void run(ConsultationInput input) {
    state = MamdaniEngine().diagnose(input);
  }

  void clear() => state = null;
}

final prefsProvider = FutureProvider<SharedPreferences>((ref) async {
  return SharedPreferences.getInstance();
});

/// Riwayat konsultasi tersimpan di shared_preferences (berjalan di web).
final historyProvider = AsyncNotifierProvider<HistoryNotifier, List<HistoryEntry>>(
  HistoryNotifier.new,
);

class HistoryNotifier extends AsyncNotifier<List<HistoryEntry>> {
  static const String _key = 'sp_ispa_riwayat';

  @override
  Future<List<HistoryEntry>> build() async {
    final SharedPreferences prefs = await ref.watch(prefsProvider.future);
    final List<String> raw = prefs.getStringList(_key) ?? <String>[];
    return raw.map(HistoryEntry.decode).toList();
  }

  Future<void> add(HistoryEntry entry) async {
    final SharedPreferences prefs = await ref.read(prefsProvider.future);
    final List<HistoryEntry> next = <HistoryEntry>[
      entry,
      ...(state.value ?? <HistoryEntry>[]),
    ];
    state = AsyncData(next);
    await prefs.setStringList(
      _key,
      next.map((HistoryEntry e) => e.encode()).toList(),
    );
  }

  Future<void> clear() async {
    final SharedPreferences prefs = await ref.read(prefsProvider.future);
    state = const AsyncData(<HistoryEntry>[]);
    await prefs.remove(_key);
  }
}
