import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sp_ispa/screens/web.dart';

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('halaman konsultasi web tampil pada ukuran desktop', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: WebConsultationScreen())),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('SP ISPA'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Konsultasi Gejala'), findsOneWidget);
    expect(find.text('Proses Diagnosis'), findsOneWidget);
  });

  testWidgets('beranda web menampilkan hero, contoh hasil, dan langkah', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: WebHomeScreen())),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      find.text('Kenali gejala ISPA\nlebih awal, lebih\ntenang.'),
      findsOneWidget,
    );
    expect(find.text('CONTOH HASIL'), findsOneWidget);
    expect(find.text('Contoh data'), findsOneWidget);
    expect(find.text('Mulai Konsultasi'), findsOneWidget);
    expect(find.text('Lihat cara kerja'), findsOneWidget);
    expect(find.text('Analisis fuzzy'), findsWidgets);
    expect(find.text('Penyakit yang dikenali'), findsOneWidget);
    expect(find.text('Pneumonia'), findsWidgets);
  });
}
