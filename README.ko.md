# flutter_naver_login
[![pub package](https://img.shields.io/pub/v/flutter_naver_login.svg)](https://pub.dev/packages/flutter_naver_login)
[![Build Status](https://img.shields.io/badge/naverAosSDK-v5.12.0-success.svg)](https://github.com/naver/naveridlogin-sdk-android)
[![iOS SDK](https://img.shields.io/badge/naverIosSDK-v5.2.x-success.svg)](https://github.com/naver/naveridlogin-sdk-ios-swift)


Android와 iOS에서 네이버 로그인 SDK를 사용하기 위한 Flutter 플러그인입니다.

### 마이그레이션
- [from: 2.1.0 이전 to: 2.1.0 이후](#마이그레이션-가이드)

## 설치

### 1. 의존성 추가
`pubspec.yaml` 파일에 다음 내용을 추가하세요:

```yaml
dependencies:
  flutter_naver_login: ^2.2.0
```

### 2. 플랫폼 설정

#### Android
1. `android/app/src/main/res/values/strings.xml` 파일에 다음 내용을 추가하세요:

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="client_id">[client_id]</string>
    <string name="client_secret">[client_secret]</string>
    <string name="client_name">[client_name]</string>
</resources>
```

2. `android/app/src/main/AndroidManifest.xml` 파일을 수정하세요:

```xml
<application
    android:name="${applicationName}"
    android:label="your_app_name"
    android:icon="@mipmap/ic_launcher">
    <!-- 중요: task affinity가 필요하지 않은 경우 android:taskAffinity="" 라인을 제거하세요 -->
    <meta-data
        android:name="com.naver.sdk.clientId"
        android:value="@string/client_id" />
    <meta-data
        android:name="com.naver.sdk.clientSecret"
        android:value="@string/client_secret" />
    <meta-data
        android:name="com.naver.sdk.clientName"
        android:value="@string/client_name" />
</application>
```

> **참고**: AndroidManifest.xml에서 `android:taskAffinity=""` 라인이 보인다면, task affinity 기능이 특별히 필요한 경우가 아니라면 제거하세요.

3. 기본 `FlutterActivity`를 사용하고 네이버 개발자센터에 앱의 Android 패키지명을 등록하세요:

```kotlin
import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity()
```

#### iOS
1. 최소 배포 타겟을 iOS 15.0 이상으로 설정하세요. Swift Package Manager와 CocoaPods 설정을 제공하며, CocoaPods 프로젝트에서는 pods를 설치하세요:
```bash
cd ios
pod install
```

2. `ios/Runner/Info.plist` 파일을 수정하세요:

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>[UrlScheme]</string>
        </array>
    </dict>
</array>

<key>LSApplicationQueriesSchemes</key>
<array>
    <string>naversearchapp</string>
    <string>naversearchthirdlogin</string>
</array>

<key>NidUrlScheme</key>
<string>[UrlScheme]</string>
<key>NidClientID</key>
<string>[ConsumerKey]</string>
<key>NidClientSecret</key>
<string>[ConsumerSecret]</string>
<key>NidAppName</key>
<string>[ServiceAppName]</string>
```

3. 동일한 콜백 URL Scheme을 네이버 개발자센터에 등록하세요. 2.2.0에서는 플러그인이 AppDelegate와 SceneDelegate 양쪽의 콜백 URL을 처리합니다. Flutter의 기본 플러그인 등록·URL 전달은 유지하고, 기존 네이버 전용 중복 URL 핸들러는 제거하세요.

SDK는 프로세스당 한 번만 초기화됩니다. 첫 초기화 전에 키를 설정하고, 키 변경 후에는 앱을 완전히 재시작하세요.

## 마이그레이션 가이드

### 2.2.0으로 마이그레이션

- Flutter 3.41 이상이 필요합니다. 각 앱의 네이버 키, Android 패키지명, iOS 콜백 URL Scheme을 직접 설정해야 합니다.
- Swift Package Manager와 CocoaPods 설정을 제공합니다. 네이티브 로그인 지원 플랫폼은 Android와 iOS입니다.
- Android 네아로 SDK를 5.12.0으로 업데이트했습니다.
- iOS 네아로 SDK를 5.2.x로 업데이트했습니다.
- iOS 최소 지원 버전은 15.0입니다. iOS SDK 요구사항에 따라 Xcode 16.0 이상이 필요합니다.
- iOS 로그인은 네이버 앱을 우선 사용하고, 네이버 앱이 없으면 인앱 브라우저로 대체합니다. 필요한 경우 `loginBehavior`를 `web` 또는 `app`으로 지정할 수 있습니다.
- 앱 프로젝트에 개인 컴퓨터 경로인 `org.gradle.java.home`을 커밋하지 말고 Flutter 또는 Android Studio에서 JDK 17을 설정하세요.

### iOS 마이그레이션 (2.1.0 이전 버전에서 2.1.0으로)

#### 1. Info.plist 수정

##### 2.1.0 이전 버전:

```xml

<key>naverServiceAppUrlScheme</key>
<string>[UrlScheme]</string>
<key>naverConsumerKey</key>
<string>[ConsumerKey]</string>
<key>naverConsumerSecret</key>
<string>[ConsumerSecret]</string>
<key>naverServiceAppName</key>
<string>[ServiceAppName]</string>
```

##### 2.1.0 이후 버전:

```xml

<key>NidUrlScheme</key>
<string>[UrlScheme]</string>
<key>NidClientID</key>
<string>[ConsumerKey]</string>
<key>NidClientSecret</key>
<string>[ConsumerSecret]</string>
<key>NidAppName</key>
<string>[ServiceAppName]</string>
```

#### 2. AppDelegate 수정

##### 2.1.0 이전 버전:

```swift
import NaverThirdPartyLogin

@UIApplicationMain
class AppDelegate: FlutterAppDelegate {
    override func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        var applicationResult = false
        if (!applicationResult) {
           applicationResult = NaverThirdPartyLoginConnection.getSharedInstance().application(app, open: url, options: options)
        }
        if (!applicationResult) {
           applicationResult = super.application(app, open: url, options: options)
        }
        return applicationResult
    }
}
```

##### 2.1.0 이후 버전:

```swift
import NidThirdPartyLogin

@UIApplicationMain
class AppDelegate: FlutterAppDelegate {
    override func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        if (NidOAuth.shared.handleURL(url) == true) { // 네이버앱에서 전달된 url인 경우
          return true
        }
        
        // 다른 앱에서 들어온 url 처리
        return false
    }
}
```

## 사용 방법

### 타입

#### NaverLoginResult
```dart
class NaverLoginResult {
  final NaverLoginStatus status;  // 로그인 상태
  final NaverAccountResult? account;  // 계정 정보
}
```

#### NaverToken
```dart
class NaverToken {
  final String accessToken;  // 액세스 토큰
  final String refreshToken;  // 리프레시 토큰
  final String tokenType;  // 토큰 타입
  final String expiresAt;  // 만료 시간
  
  bool isValid();  // 토큰 유효성 검사
}
```

#### NaverAccountResult
```dart
class NaverAccountResult {
  final String id;  // 사용자 ID
  final String nickname;  // 닉네임
  final String name;  // 이름
  final String email;  // 이메일
  final String gender;  // 성별
  final String age;  // 나이
  final String birthday;  // 생일
  final String birthyear;  // 출생년도
  final String profileImage;  // 프로필 이미지
  final String mobile;  // 휴대폰 번호
  final String mobileE164;  // E164 형식의 휴대폰 번호
}
```

#### NaverLoginStatus
```dart
enum NaverLoginStatus {
  loggedIn,  // 로그인됨
  loggedOut,  // 로그아웃됨
  error  // 에러
}
```

### API 사용 예제

#### 로그인
```dart
try {
  final NaverLoginResult res = await FlutterNaverLogin.logIn();
  if (res.status == NaverLoginStatus.loggedIn) {
    // 로그인 성공
    final account = res.account;
    print('사용자 이름: ${account?.name}');
  }
} catch (error) {
  print('로그인 실패: $error');
}
```

#### 현재 액세스 토큰 가져오기
```dart
try {
  final NaverToken token = await FlutterNaverLogin.getCurrentAccessToken();
  if (token.isValid()) {
    // 토큰을 인증에 사용하되 로그에는 출력하지 마세요.
    print('토큰 타입: ${token.tokenType}');
    print('만료 시간: ${token.expiresAt}');
  }
} catch (error) {
  print('토큰 가져오기 실패: $error');
}
```

#### 현재 계정 정보 가져오기
```dart
try {
  final NaverAccountResult account = await FlutterNaverLogin.getCurrentAccount();
  print('사용자 이름: ${account.name}');
  print('이메일: ${account.email}');
  print('프로필 이미지: ${account.profileImage}');
} catch (error) {
  print('계정 정보 가져오기 실패: $error');
}
```

#### 로그아웃
```dart
try {
  final NaverLoginResult res = await FlutterNaverLogin.logOut();
  if (res.status == NaverLoginStatus.loggedOut) {
    // 로그아웃 성공
  }
} catch (error) {
  print('로그아웃 실패: $error');
}
```

#### 로그아웃 및 토큰 삭제
```dart
try {
  final NaverLoginResult res = await FlutterNaverLogin.logOutAndDeleteToken();
  if (res.status == NaverLoginStatus.loggedOut) {
    // 로그아웃 및 토큰 삭제 성공
  }
} catch (error) {
  print('로그아웃 및 토큰 삭제 실패: $error');
}
```

## 문제 해결

### iOS 문제

1. **CocoaPods 버전 에러**
   - 해결방법: Podfile에 최소 배포 타겟을 지정하세요:
   ```ruby
   platform :ios, '15.0'
   ```

2. **빌드 시스템 에러**
   - Flutter 3.41 이상, Xcode 16 이상, iOS 배포 타겟 15 이상인지 확인하세요. 기본 Xcode 빌드 시스템을 사용하세요.

3. **링커 에러**
   - 해결방법: 빌드 폴더를 정리하고 다시 빌드하세요:
   ```bash
   cd ios
   pod deintegrate
   pod install
   ```

### Android 문제

1. **뒤로가기 버튼 문제**
   - 기본 Flutter Activity를 사용하고 로그인 취소 시 앱으로 정상 복귀하는지 확인하세요.

2. **Proguard 문제**
   - R8이 활성화된 릴리즈 빌드에서 확인하세요. 난독화를 전체 비활성화하지 말고 누락된 클래스·keep rule 오류를 확인하세요.

## 기여하기

이슈나 풀 리퀘스트를 통해 프로젝트에 기여해주세요.

## 라이선스

이 프로젝트는 MIT 라이선스 하에 있습니다. 자세한 내용은 LICENSE 파일을 참조하세요.
