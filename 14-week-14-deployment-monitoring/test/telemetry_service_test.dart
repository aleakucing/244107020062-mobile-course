import 'package:deployment_monitoring_lab/telemetry_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late InMemoryAnalyticsTracker analytics;
  late InMemoryCrashReporter crashReporter;
  late TelemetryService service;

  setUp(() {
    analytics = InMemoryAnalyticsTracker();
    crashReporter = InMemoryCrashReporter();
    service = TelemetryService(
      analytics: analytics,
      crashReporter: crashReporter,
    );
  });

  test('logBetaFeedbackSent mencatat event non-sensitif dan membuang PII', () {
    service.logBetaFeedbackSent(
      screenName: 'home',
      extraParameters: {
        'email': 'student@polinema.ac.id',
        'token': 'abc123',
        'flow': 'beta_card',
      },
    );

    expect(analytics.events, hasLength(1));
    final event = analytics.events.first;
    expect(event.name, 'beta_feedback_sent');
    expect(event.parameters['screen_name'], 'home');
    expect(event.parameters['flow'], 'beta_card');
    expect(event.parameters.containsKey('email'), isFalse);
    expect(event.parameters.containsKey('token'), isFalse);
  });

  test('recordNonFatalTestError mencatat error non-fatal yang tersamarkan', () {
    service.recordNonFatalTestError(
      detail: 'Gagal memuat untuk user@polinema.ac.id',
    );

    expect(crashReporter.errors, hasLength(1));
    final recorded = crashReporter.errors.first;
    expect(recorded.fatal, isFalse);
    expect(recorded.reason, 'non_fatal_beta_check');
    expect(recorded.message, isNot(contains('user@polinema.ac.id')));
    expect(recorded.message, contains('[REDACTED_EMAIL]'));
  });

  test('recordFatalError menandai error sebagai fatal', () {
    service.recordFatalError(
      Exception('Fatal api_key=abc999'),
      StackTrace.current,
      reason: 'fatal_check',
    );

    expect(crashReporter.errors, hasLength(1));
    expect(crashReporter.errors.first.fatal, isTrue);
    expect(crashReporter.errors.first.message, isNot(contains('abc999')));
  });
}
