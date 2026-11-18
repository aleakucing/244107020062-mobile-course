import 'package:ci_cd_lab/app_version.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppVersionInfo.parsePubspecVersion', () {
    test('mem-parsing versi semantic yang valid', () {
      final info = AppVersionInfo.parsePubspecVersion('1.0.0+1');
      expect(info.major, 1);
      expect(info.minor, 0);
      expect(info.patch, 0);
      expect(info.buildNumber, 1);
      expect(info.fullVersion, '1.0.0+1');
      expect(info.gitTag, 'v1.0.0');
    });

    test(
      'menghitung versi patch dan minor berikutnya dengan buildNumber naik',
      () {
        final current = AppVersionInfo.parsePubspecVersion('1.0.0+1');
        expect(current.nextPatch().fullVersion, '1.0.1+2');
        expect(current.nextPatch().gitTag, 'v1.0.1');
        expect(current.nextMinor().fullVersion, '1.1.0+2');
        expect(current.nextMinor().gitTag, 'v1.1.0');
      },
    );

    test('menolak format versi tanpa build number', () {
      expect(
        () => AppVersionInfo.parsePubspecVersion('1.0.0'),
        throwsFormatException,
      );
    });

    test('menolak build number 0', () {
      expect(
        () => AppVersionInfo.parsePubspecVersion('1.0.0+0'),
        throwsFormatException,
      );
    });
  });
}
