import 'package:flutter_test/flutter_test.dart';
import 'package:secure_mobile_lab/main.dart';

import 'fake_token_store.dart';

void main() {
  testWidgets(
    'SecureMobileLabApp menyamarkan token, menampilkan 403 umum, dan membersihkan sesi saat logout',
    (tester) async {
      await tester.pumpWidget(SecureMobileLabApp(tokenStore: FakeTokenStore()));

      expect(find.text('Preview Token: Belum login'), findsOneWidget);

      await tester.tap(find.text('Login Demo'));
      await tester.pumpAndSettle();
      expect(find.textContaining('[TERSAMARKAN]'), findsOneWidget);
      expect(
        find.textContaining('demo_access_token_do_not_expose'),
        findsNothing,
      );

      await tester.tap(find.text('Simulasi 403 Ditolak'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('Akses ditolak. Anda tidak memiliki izin'),
        findsOneWidget,
      );

      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();
      expect(find.text('Preview Token: Belum login'), findsOneWidget);
    },
  );
}
