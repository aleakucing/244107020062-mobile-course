import 'package:flutter/material.dart';

import 'app_version.dart';

void main() {
  runApp(const CiCdStatusApp());
}

class PipelineStage {
  const PipelineStage({
    required this.title,
    required this.command,
    required this.purpose,
    required this.icon,
  });

  final String title;
  final String command;
  final String purpose;
  final IconData icon;
}

class CiCdStatusApp extends StatelessWidget {
  const CiCdStatusApp({super.key});

  static const List<PipelineStage> stages = [
    PipelineStage(
      title: '1. Format Check',
      command: 'dart format --output=none --set-exit-if-changed .',
      purpose: 'Menjaga konsistensi gaya kode sebelum merge.',
      icon: Icons.format_align_left,
    ),
    PipelineStage(
      title: '2. Static Analysis',
      command: 'flutter analyze --fatal-infos',
      purpose: 'Menangkap error, warning, dan lint lebih awal.',
      icon: Icons.rule_folder_outlined,
    ),
    PipelineStage(
      title: '3. Automated Test & Coverage',
      command: 'flutter test --no-pub --coverage',
      purpose: 'Memastikan seluruh unit dan widget test lulus.',
      icon: Icons.verified_outlined,
    ),
    PipelineStage(
      title: '4. Build APK/AAB Artifact',
      command: 'flutter build apk --release & appbundle --release',
      purpose: 'Menghasilkan artefak uji yang dapat diunduh dari Actions.',
      icon: Icons.archive_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final current = AppVersionInfo.current;
    final nextRelease = current.nextMinor();

    return MaterialApp(
      title: 'CI/CD Automation Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B4D3E)),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('CI/CD Automation Lab'),
          centerTitle: false,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Versi Aplikasi & Rencana Rilis',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Versi aktif: ${current.fullVersion} (${current.gitTag})',
                    ),
                    Text(
                      'Rencana rilis berikutnya: ${nextRelease.fullVersion} (${nextRelease.gitTag})',
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Keamanan: secrets & keystore tidak disimpan di repositori; '
                      'dikelola melalui GitHub Actions Secrets pada workflow rilis.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Tahapan Pipeline Otomatis',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final stage in stages)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: Icon(stage.icon),
                  title: Text(stage.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(stage.purpose),
                      const SizedBox(height: 4),
                      Text(
                        stage.command,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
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
