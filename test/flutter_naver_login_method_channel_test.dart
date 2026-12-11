import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_naver_login/flutter_naver_login_method_channel.dart';
import 'package:flutter_naver_login/interface/types/naver_login_status.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel channel = MethodChannel('flutter_naver_login');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          switch (methodCall.method) {
            case 'logIn':
              return <String, dynamic>{
                'status': 'loggedIn',
                'accessToken': <String, dynamic>{
                  'accessToken': 'access-token',
                  'refreshToken': 'refresh-token',
                  'expiresAt': '2099-01-01T00:00:00Z',
                  'tokenType': 'bearer',
                },
              };
            case 'logOut':
              return null;
            case 'isLoggedIn':
              return {'status': 'loggedIn'};
            case 'logoutAndDeleteToken':
              return {'status': 'error', 'errorMessage': 'server rejected'};
            case 'refreshAccessTokenWithRefreshToken':
              return {
                'status': 'loggedIn',
                'accessToken': {
                  'accessToken': 'new-access',
                  'refreshToken': 'new-refresh',
                  'expiresAt': '2099-01-01T00:00:00Z',
                  'tokenType': 'bearer',
                },
              };
            default:
              return <String, dynamic>{'status': 'loggedOut'};
          }
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('parses a native login response', () async {
    final result = await MethodChannelFlutterNaverLogin().logIn();

    expect(result.status, NaverLoginStatus.loggedIn);
    expect(result.accessToken?.accessToken, 'access-token');
  });

  test('treats an empty logout response as logged out', () async {
    final result = await MethodChannelFlutterNaverLogin().logOut();

    expect(result.status, NaverLoginStatus.loggedOut);
  });

  test('reads the native status map', () async {
    expect(await MethodChannelFlutterNaverLogin().isLoggedIn(), isTrue);
  });

  test('preserves token deletion errors', () async {
    final result =
        await MethodChannelFlutterNaverLogin().logOutAndDeleteToken();
    expect(result.status, NaverLoginStatus.error);
    expect(result.errorMessage, 'server rejected');
  });

  test('reads refreshed tokens from the nested native response', () async {
    final result =
        await MethodChannelFlutterNaverLogin()
            .refreshAccessTokenWithRefreshToken();
    expect(result.accessToken, 'new-access');
    expect(result.refreshToken, 'new-refresh');
  });
}
