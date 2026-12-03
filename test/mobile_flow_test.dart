import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sp_ispa/data/symptoms.dart';
import 'package:sp_ispa/models/consultation_input.dart';
import 'package:sp_ispa/providers/app_providers.dart';
import 'package:sp_ispa/screens/consultation.dart';
import 'package:sp_ispa/screens/home.dart';
import 'package:sp_ispa/screens/result.dart';
import 'package:sp_ispa/widgets/bottom_nav.dart';

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  void setMobileSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('Beranda: hero hitam, 6 chip penyakit, bottom nav', (
    WidgetTester tester,
  ) async {
    setMobileSize(tester);
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: HomeScreen())),
    );

    expect(find.text('Cek gejala ISPA lebih awal'), findsOneWidget);
    expect(find.text('Mulai Konsultasi'), findsOneWidget);
    expect(find.text('Common cold'), findsOneWidget);
    expect(find.text('Pneumonia'), findsOneWidget);
    expect(find.text('Analisis fuzzy'), findsOneWidget);
    expect(find.byType(BottomNav), findsOneWidget);
  });

  testWidgets('Konsultasi: progress 0 dari 13 + validasi saat diproses', (
    WidgetTester tester,
  ) async {
    setMobileSize(tester);
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: ConsultationScreen())),
    );

    expect(find.text('Pertanyaan 0 dari 13'), findsOneWidget);
    expect(find.text('Proses Diagnosis'), findsOneWidget);
    expect(find.text('Reset'), findsOneWidget);

    await tester.ensureVisible(find.text('Proses Diagnosis'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Proses Diagnosis'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Suhu tubuh wajib diisi.'), findsWidgets);
    expect(
      find.textContaining('Frekuensi batuk wajib diisi.'),
      findsWidgets,
    );
    expect(
      find.textContaining('Jawaban "Nyeri kepala" wajib diisi.'),
      findsWidgets,
    );
  });

  testWidgets('Hasil: Pneumonia teratas + disclaimer', (
    WidgetTester tester,
  ) async {
    setMobileSize(tester);
    final ProviderContainer container = ProviderContainer();
    const Set<String> ya = <String>{
      SymptomKeys.berdahak,
      SymptomKeys.sesakNafas,
      SymptomKeys.nyeriDada,
    };
    final ConsultationInput input = ConsultationInput(
      temperature: 40,
      coughPerMinute: 12,
      answers: <String, bool>{
        for (final Symptom s in yesNoSymptoms) s.id: ya.contains(s.id),
      },
    );
    container.read(resultProvider.notifier).run(input);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: ResultScreen()),
      ),
    );

    expect(find.text('Pneumonia'), findsWidgets);
    expect(find.textContaining('Nilai kedekatan 0.50'), findsOneWidget);
    expect(find.textContaining('Nilai inferensi 0.50'), findsOneWidget);
    expect(
      find.text('Sistem ini tidak menggantikan dokter.'),
      findsOneWidget,
    );
    expect(find.text('Konsultasi Ulang'), findsOneWidget);
    container.dispose();
  });
}
