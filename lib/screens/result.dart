import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sp_ispa/providers/app_providers.dart';
import 'package:sp_ispa/widgets/blur_background.dart';
import 'package:sp_ispa/widgets/glass_app_bar.dart';
import 'package:sp_ispa/widgets/result_panel.dart';

class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const GlassAppBar(title: 'Hasil Diagnosis', showBack: true),
      body: BlurBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const ResultPanel(),
              const SizedBox(height: 20),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(formProvider.notifier).reset();
                    ref.read(resultProvider.notifier).clear();
                    context.go('/konsultasi');
                  },
                  child: const Text('Konsultasi Ulang'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
