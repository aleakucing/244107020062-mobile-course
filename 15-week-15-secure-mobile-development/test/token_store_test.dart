import 'package:flutter_test/flutter_test.dart';

import 'fake_token_store.dart';

void main() {
  test(
    'TokenStore menyimpan, membaca, dan menghapus token saat clear',
    () async {
      final store = FakeTokenStore();

      await store.save('access-123', 'refresh-456');
      expect(await store.readAccess(), 'access-123');
      expect(await store.readRefresh(), 'refresh-456');

      await store.clear();
      expect(await store.readAccess(), isNull);
      expect(await store.readRefresh(), isNull);
    },
  );
}
