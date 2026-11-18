import 'package:ci_cd_lab/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CiCdStatusApp menampilkan versi dan 4 tahap pipeline', (
    tester,
  ) async {
    await tester.pumpWidget(const CiCdStatusApp());

    expect(find.text('CI/CD Automation Lab'), findsOneWidget);
    expect(find.textContaining('1.0.0+1'), findsOneWidget);
    expect(find.text('1. Format Check'), findsOneWidget);
    expect(find.text('2. Static Analysis'), findsOneWidget);
    expect(find.text('3. Automated Test & Coverage'), findsOneWidget);
    expect(find.text('4. Build APK/AAB Artifact'), findsOneWidget);
  });
}
