// This is a basic Flutter integration test.
//
// Since integration tests run in a full Flutter application, they can interact
// with the host side of a plugin implementation, unlike Dart unit tests.
//
// For more information about Flutter integration tests, please see
// https://flutter.dev/to/integration-testing

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:flutter_naver_login/flutter_naver_login.dart';
import 'package:flutter_naver_login/interface/types/naver_login_status.dart';
import 'package:flutter_naver_login_example/main.dart' as demo;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('native demo and logged-out SDK calls', (tester) async {
    await demo.main();
    await tester.pumpAndSettle();
    expect(find.text('Flutter Naver Login Sample'), findsOneWidget);
    expect(find.text('로그인'), findsOneWidget);
    final logout = await FlutterNaverLogin.logOut().timeout(
      const Duration(seconds: 15),
    );
    expect(logout.status, NaverLoginStatus.loggedOut);
    expect(await FlutterNaverLogin.isLoggedIn(), isFalse);
    expect(
      (await FlutterNaverLogin.getCurrentAccessToken()).isValid(),
      isFalse,
    );
    expect((await FlutterNaverLogin.getCurrentAccount()).id, anyOf(isNull, isEmpty));
    expect(tester.takeException(), isNull);
  });
}
