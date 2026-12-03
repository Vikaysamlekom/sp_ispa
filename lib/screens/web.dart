import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sp_ispa/core/theme.dart';
import 'package:sp_ispa/data/diseases.dart';
import 'package:sp_ispa/screens/about.dart';
import 'package:sp_ispa/widgets/blur_background.dart';
import 'package:sp_ispa/widgets/consultation_form.dart';
import 'package:sp_ispa/widgets/glass_card.dart';
import 'package:sp_ispa/widgets/result_panel.dart';

/// Pemetaan menu header web ke rute yang benar.
String ruteMenuWeb(String key) {
  switch (key) {
    case 'beranda':
      return '/';
    case 'kontak':
      return '/tentang';
    default:
      return '/$key';
  }
}

/// Header web: logo, menu, tombol Masuk.
class WebHeader extends StatelessWidget {
  const WebHeader({super.key, this.active = ''});

  final String active;

  @override
  Widget build(BuildContext context) {
    return Container(
          height: 72,
          padding: const EdgeInsets.symmetric(horizontal: 32),
          decoration: const BoxDecoration(
            color: AppColors.glass,
            border: Border(
              bottom: BorderSide(color: AppColors.glassBorder, width: 1),
            ),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Tooltip(
                  message: 'SP ISPA',
                  child: Semantics(
                    label: 'Logo SP ISPA',
                    child: Icon(Icons.add, color: AppColors.white, size: 28),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text('SP ISPA', style: AppText.headline.copyWith(fontSize: 24)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Sistem Pakar Pernafasan',
                  style: AppText.body,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Spacer(),
              for (final MapEntry<String, String> item in const <String, String>{
                'beranda': 'Beranda',
                'tentang': 'Tentang ISPA',
                'konsultasi': 'Konsultasi',
                'kontak': 'Kontak',
              }.entries)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Semantics(
                    button: true,
                    label: item.value,
                    child: InkWell(
                      onTap: () => context.go(ruteMenuWeb(item.key)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 12,
                        ),
                        child: Text(
                          item.value,
                          style: AppText.bodyStrong.copyWith(
                            color: active == item.key
                                ? AppColors.accent
                                : AppColors.secondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 16),
              SizedBox(
                height: 44,
                child: ElevatedButton(
                  onPressed: () => context.go('/masuk'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.ink,
                    foregroundColor: AppColors.white,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                  ),
                  child: const Text('Masuk'),
                ),
              ),
            ],
          ),
    );
  }
}

/// Beranda web: hero, contoh hasil, 3 langkah, dan chip penyakit.
class WebHomeScreen extends StatefulWidget {
  const WebHomeScreen({super.key});

  @override
  State<WebHomeScreen> createState() => _WebHomeScreenState();
}

class _WebHomeScreenState extends State<WebHomeScreen> {
  final ScrollController _scroll = ScrollController();
  final GlobalKey _caraKerjaKey = GlobalKey(debugLabel: 'cara-kerja-web');

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _lihatCaraKerja() {
    final BuildContext? ctx = _caraKerjaKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Widget hero = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.glass,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: Text(
            'Sistem pakar · Logika fuzzy Mamdani',
            style: AppText.bodyStrong.copyWith(color: AppColors.accent),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Kenali gejala ISPA\nlebih awal, lebih\ntenang.',
          style: AppText.display.copyWith(
            fontSize: 64,
            height: 1.02,
            letterSpacing: -2.4,
          ),
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'Jawab 13 pertanyaan singkat tentang gejala Anda. Sistem '
            'menganalisis dan memberi perkiraan penyakit beserta '
            'penanganannya.',
            style: AppText.body.copyWith(fontSize: 18),
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: () => context.go('/konsultasi'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.ink,
                  foregroundColor: AppColors.white,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                ),
                child: const Text('Mulai Konsultasi'),
              ),
            ),
            SizedBox(
              height: 56,
              child: OutlinedButton(
                onPressed: _lihatCaraKerja,
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.glass,
                  foregroundColor: AppColors.ink,
                  side: const BorderSide(color: AppColors.glassBorder),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                ),
                child: const Text('Lihat cara kerja'),
              ),
            ),
          ],
        ),
      ],
    );

    return Scaffold(
      body: BlurBackground(
        child: Column(
          children: <Widget>[
            const WebHeader(active: 'beranda'),
            Expanded(
              child: SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 40,
                ),
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final bool duaKolom = constraints.maxWidth >= 1100;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        if (duaKolom)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Expanded(flex: 5, child: hero),
                              const SizedBox(width: 40),
                              const SizedBox(
                                width: 460,
                                child: _ContohHasilCard(),
                              ),
                            ],
                          )
                        else
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                              hero,
                              const SizedBox(height: 32),
                              const _ContohHasilCard(),
                            ],
                          ),
                        const SizedBox(height: 56),
                        _CaraKerja(key: _caraKerjaKey),
                        const SizedBox(height: 40),
                        const _DaftarPenyakit(),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatContoh(double value) =>
    value.toStringAsFixed(2).replaceFirst('.', ',');

class _ContohHasilCard extends StatelessWidget {
  const _ContohHasilCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: AppRadius.cardLarge,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                'CONTOH HASIL',
                style: AppText.caption.copyWith(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
              const Spacer(),
              Text('Contoh data', style: AppText.caption),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Penyakit paling mungkin',
                  style: AppText.caption.copyWith(color: AppColors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  'Pneumonia',
                  style: AppText.onHero.copyWith(fontSize: 36),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          for (final (String nama, double nilai) in <(String, double)>[
            ('Pneumonia', 0.82),
            ('Bronkitis', 0.55),
            ('Common cold', 0.30),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                children: <Widget>[
                  SizedBox(width: 120, child: Text(nama, style: AppText.bodyStrong)),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      child: Container(
                        height: 10,
                        color: const Color(0xFFE4EAF4),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: nilai,
                            child: Container(
                              decoration: BoxDecoration(
                                color: nilai > 0.8
                                    ? AppColors.accent
                                    : const Color(0xFFB4C8EE),
                                borderRadius:
                                    BorderRadius.circular(AppRadius.pill),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 48,
                    child: Text(
                      _formatContoh(nilai),
                      style: AppText.bodyStrong,
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 4),
          Text(
            'Ilustrasi. Pada hasil asli, nilai terkecil = paling dekat '
            'dengan gejala Anda.',
            style: AppText.caption.copyWith(fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _CaraKerja extends StatelessWidget {
  const _CaraKerja({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const _Langkah(
          nomor: 1,
          judul: 'Isi gejala',
          deskripsi: 'Masukkan suhu tubuh, frekuensi batuk, dan gejala lain '
              'yang Anda rasakan.',
        ),
        const SizedBox(height: 16),
        const _Langkah(
          nomor: 2,
          judul: 'Analisis fuzzy',
          deskripsi: 'Sistem menghitung tingkat kedekatan gejala dengan '
              'tiap penyakit ISPA.',
        ),
        const SizedBox(height: 16),
        const _Langkah(
          nomor: 3,
          judul: 'Lihat hasil',
          deskripsi: 'Dapatkan diagnosis awal dan saran penanganan dari pakar.',
        ),
      ],
    );
  }
}

class _Langkah extends StatelessWidget {
  const _Langkah({
    required this.nomor,
    required this.judul,
    required this.deskripsi,
  });

  final int nomor;
  final String judul;
  final String deskripsi;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.ink,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$nomor',
              style: AppText.bodyStrong.copyWith(color: AppColors.white),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(judul, style: AppText.title),
                const SizedBox(height: 6),
                Text(deskripsi, style: AppText.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DaftarPenyakit extends StatelessWidget {
  const _DaftarPenyakit();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text('Penyakit yang dikenali', style: AppText.title),
        const SizedBox(width: 24),
        Expanded(
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: <Widget>[
              for (final Disease d in diseases)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.glass,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(color: AppColors.glassBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(d.name, style: AppText.bodyStrong),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Web: header + dua kolom (form kiri, hasil kanan).
class WebConsultationScreen extends StatelessWidget {
  const WebConsultationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurBackground(
        child: Column(
          children: <Widget>[
            const WebHeader(active: 'konsultasi'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(
                      width: 460,
                      child: Scrollbar(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(right: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Konsultasi Gejala',
                                style: AppText.display.copyWith(fontSize: 48),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Isi 13 gejala di bawah, lalu jalankan analisis '
                                'fuzzy untuk melihat hasil.',
                                style: AppText.body,
                              ),
                              const SizedBox(height: 24),
                              const ConsultationForm(),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 32),
                    Expanded(
                      child: Scrollbar(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(right: 12),
                          child: const ResultPanel(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WebAboutScreen extends StatelessWidget {
  const WebAboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurBackground(
        child: Column(
          children: <Widget>[
            const WebHeader(active: 'tentang'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: const AboutContent(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tombol "Masuk" di web hanya placeholder.
class LoginPlaceholderScreen extends StatelessWidget {
  const LoginPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlurBackground(
        child: Column(
          children: <Widget>[
            const WebHeader(),
            Expanded(
              child: Center(
                child: GlassCard(
                  child: Text(
                    '[FITUR LOGIN BELUM DIBUAT]',
                    style: AppText.headline,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
