import 'package:flutter/foundation.dart';

import 'log_sanitizer.dart';

class RecordedEvent {
  const RecordedEvent({
    required this.name,
    required this.parameters,
    required this.timestamp,
  });

  final String name;
  final Map<String, Object> parameters;
  final DateTime timestamp;
}

class RecordedError {
  const RecordedError({
    required this.message,
    required this.fatal,
    required this.reason,
    required this.timestamp,
  });

  final String message;
  final bool fatal;
  final String? reason;
  final DateTime timestamp;
}

abstract interface class AnalyticsTracker {
  void logEvent(String name, {Map<String, Object?> parameters = const {}});
}

abstract interface class CrashReporter {
  void recordError(
    Object error,
    StackTrace stack, {
    bool fatal = false,
    String? reason,
  });
}

class InMemoryAnalyticsTracker implements AnalyticsTracker {
  final List<RecordedEvent> events = [];

  @override
  void logEvent(String name, {Map<String, Object?> parameters = const {}}) {
    events.add(
      RecordedEvent(
        name: name,
        parameters: LogSanitizer.sanitizeParameters(parameters),
        timestamp: DateTime.now(),
      ),
    );
  }
}

class InMemoryCrashReporter implements CrashReporter {
  final List<RecordedError> errors = [];

  @override
  void recordError(
    Object error,
    StackTrace stack, {
    bool fatal = false,
    String? reason,
  }) {
    errors.add(
      RecordedError(
        message: LogSanitizer.sanitize(error.toString()),
        fatal: fatal,
        reason: reason == null ? null : LogSanitizer.sanitize(reason),
        timestamp: DateTime.now(),
      ),
    );
  }
}

class TelemetryService {
  TelemetryService({required this.analytics, required this.crashReporter});

  final AnalyticsTracker analytics;
  final CrashReporter crashReporter;

  void logBetaFeedbackSent({
    String screenName = 'home',
    Map<String, Object?> extraParameters = const {},
  }) {
    final merged = <String, Object?>{
      ...extraParameters,
      'screen_name': screenName,
    };
    analytics.logEvent(
      'beta_feedback_sent',
      parameters: LogSanitizer.sanitizeParameters(merged),
    );
  }

  void recordNonFatalTestError({
    String detail = 'Simulasi error non-fatal untuk uji monitoring',
  }) {
    crashReporter.recordError(
      StateError(LogSanitizer.sanitize(detail)),
      StackTrace.current,
      fatal: false,
      reason: 'non_fatal_beta_check',
    );
  }

  void recordFatalError(Object error, StackTrace stack, {String? reason}) {
    crashReporter.recordError(
      LogSanitizer.sanitize(error.toString()),
      stack,
      fatal: true,
      reason: reason == null ? null : LogSanitizer.sanitize(reason),
    );
  }

  static void installErrorHandlers(CrashReporter reporter) {
    FlutterError.onError = (FlutterErrorDetails details) {
      reporter.recordError(
        LogSanitizer.sanitize(details.exceptionAsString()),
        details.stack ?? StackTrace.current,
        fatal: true,
        reason: 'flutter_framework_error',
      );
    };

    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      reporter.recordError(
        LogSanitizer.sanitize(error.toString()),
        stack,
        fatal: true,
        reason: 'platform_dispatcher_error',
      );
      return true;
    };
  }
}
