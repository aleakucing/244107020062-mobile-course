import 'package:flutter/material.dart';

import 'log_sanitizer.dart';
import 'release_info.dart';
import 'telemetry_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final analytics = InMemoryAnalyticsTracker();
  final crashReporter = InMemoryCrashReporter();
  TelemetryService.installErrorHandlers(crashReporter);

  runApp(
    DeploymentMonitoringApp(analytics: analytics, crashReporter: crashReporter),
  );
}

class DeploymentMonitoringApp extends StatefulWidget {
  const DeploymentMonitoringApp({
    super.key,
    this.analytics,
    this.crashReporter,
  });

  final InMemoryAnalyticsTracker? analytics;
  final InMemoryCrashReporter? crashReporter;

  @override
  State<DeploymentMonitoringApp> createState() =>
      _DeploymentMonitoringAppState();
}

class _DeploymentMonitoringAppState extends State<DeploymentMonitoringApp> {
  late final InMemoryAnalyticsTracker _analytics;
  late final InMemoryCrashReporter _crashReporter;
  late final TelemetryService _telemetry;
  final TextEditingController _logController = TextEditingController(
    text:
        'GET https://api.example.ac.id/profile?api_key=demo123 '
        'Authorization: Bearer eyJhbGciOiJIUzI1NiJ9.payload.sig '
        'user=mahasiswa@polinema.ac.id',
  );
  String _sanitizedOutput = '';

  @override
  void initState() {
    super.initState();
    _analytics = widget.analytics ?? InMemoryAnalyticsTracker();
    _crashReporter = widget.crashReporter ?? InMemoryCrashReporter();
    _telemetry = TelemetryService(
      analytics: _analytics,
      crashReporter: _crashReporter,
    );
    _sanitizedOutput = LogSanitizer.sanitize(_logController.text);
  }

  @override
  void dispose() {
    _logController.dispose();
    super.dispose();
  }

  void _sendFeedback(BuildContext context) {
    setState(() {
      _telemetry.logBetaFeedbackSent(screenName: 'home');
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Event beta_feedback_sent tercatat (non-sensitif).'),
      ),
    );
  }

  void _triggerNonFatalError() {
    setState(() {
      _telemetry.recordNonFatalTestError();
    });
  }

  void _runSanitizer() {
    setState(() {
      _sanitizedOutput = LogSanitizer.sanitize(_logController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deployment & Monitoring Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D47A1)),
        useMaterial3: true,
      ),
      home: Builder(
        builder: (innerContext) => Scaffold(
          appBar: AppBar(title: const Text('Deployment & Monitoring Lab')),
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
                        'Kandidat Rilis Beta',
                        style: Theme.of(innerContext).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text('Versi: ${currentBetaRelease.fullVersion}'),
                      Text('Track: ${currentBetaRelease.track}'),
                      Text('Jalur: ${currentBetaRelease.distributionChannel}'),
                      Text('Commit ref: ${currentBetaRelease.commitRef}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: () => _sendFeedback(innerContext),
                    icon: const Icon(Icons.feedback_outlined),
                    label: const Text('Kirim Umpan Balik Beta'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _triggerNonFatalError,
                    icon: const Icon(Icons.bug_report_outlined),
                    label: const Text('Uji Error Non-Fatal (Simulasi)'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Uji Sanitasi Log untuk AI',
                        style: Theme.of(innerContext).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _logController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Contoh log mentah',
                        ),
                      ),
                      const SizedBox(height: 8),
                      FilledButton.tonal(
                        onPressed: _runSanitizer,
                        child: const Text('Samarkan Log'),
                      ),
                      const SizedBox(height: 8),
                      SelectableText(
                        _sanitizedOutput,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Riwayat Telemetry Lokal (${_analytics.events.length} event, '
                '${_crashReporter.errors.length} error)',
                style: Theme.of(innerContext).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (final event in _analytics.events.reversed)
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.analytics_outlined),
                  title: Text(event.name),
                  subtitle: Text(event.parameters.toString()),
                ),
              for (final err in _crashReporter.errors.reversed)
                ListTile(
                  dense: true,
                  leading: Icon(
                    err.fatal ? Icons.error : Icons.warning_amber_outlined,
                  ),
                  title: Text(
                    '${err.fatal ? "FATAL" : "NON-FATAL"}: ${err.reason ?? "-"}',
                  ),
                  subtitle: Text(err.message),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
