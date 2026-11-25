import 'package:deployment_monitoring_lab/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'DeploymentMonitoringApp menampilkan versi 1.0.0+2 dan mencatat telemetry lokal',
    (tester) async {
      await tester.pumpWidget(const DeploymentMonitoringApp());

      expect(find.text('Deployment & Monitoring Lab'), findsOneWidget);
      expect(find.text('Versi: 1.0.0+2'), findsOneWidget);
      expect(find.textContaining('[REDACTED_EMAIL]'), findsOneWidget);

      await tester.tap(find.text('Kirim Umpan Balik Beta'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Uji Error Non-Fatal (Simulasi)'));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pumpAndSettle();
      expect(find.text('beta_feedback_sent'), findsOneWidget);
      expect(
        find.textContaining('NON-FATAL: non_fatal_beta_check'),
        findsOneWidget,
      );
    },
  );
}
