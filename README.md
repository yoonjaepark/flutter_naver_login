# flutter_naver_login
[![pub package](https://img.shields.io/pub/v/flutter_naver_login.svg)](https://pub.dev/packages/flutter_naver_login)
[![Build Status](https://img.shields.io/badge/naverAosSDK-v5.12.0-success.svg)](https://github.com/naver/naveridlogin-sdk-android)
[![iOS SDK](https://img.shields.io/badge/naverIosSDK-v5.2.x-success.svg)](https://github.com/naver/naveridlogin-sdk-ios-swift)

A Flutter plugin for using the native Naver Login SDKs on Android and iOS.

## AndroidX support

- for [AndroidX Flutter projects](https://flutter.dev/docs/development/packages-and-plugins/androidx-compatibility)

## Migration 
[from pre-2.1.0 to 2.1.0](#migration-guide).

## Installation

### 1. Add dependency
Add the following to your `pubspec.yaml` file:

```yaml
dependencies:
  flutter_naver_login: ^2.2.0
```

### 2. Platform Setup

#### Android
1. Add the following to your `android/app/src/main/res/values/strings.xml`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="client_id">[client_id]</string>
    <string name="client_secret">[client_secret]</string>
    <string name="client_name">[client_name]</string>
</resources>
```

2. Update your `android/app/src/main/AndroidManifest.xml`:

```xml
<application
    android:name="${applicationName}"
    android:label="your_app_name"
    android:icon="@mipmap/ic_launcher">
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

3. Keep the standard `FlutterActivity` in your MainActivity. Register your application's package name in the NAVER developer console:

```kotlin
import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity()
```

#### iOS
1. Set the deployment target to iOS 15.0 or later. The plugin provides Swift Package Manager and CocoaPods manifests. For CocoaPods projects, install pods:
```bash
cd ios
pod install
```

2. Update your `ios/Runner/Info.plist`:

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

3. Register the same callback scheme in the NAVER developer console. Version 2.2.0 forwards callback URLs through the plugin for both AppDelegate and SceneDelegate. Preserve Flutter's normal plugin registration and URL forwarding; remove duplicate NAVER-specific URL handlers when migrating.

The SDK accepts initialization only once per process. Configure credentials before the first SDK initialization, then restart the app after changing them.

## Migration Guide

### Migration to 2.2.0

- Requires Flutter 3.41 or later. Each app must configure its own NAVER credentials, Android package name, and iOS callback URL scheme.
- Swift Package Manager and CocoaPods integration are both provided; native login is supported on Android and iOS only.
- Android NAVER Login SDK is upgraded to 5.12.0.
- iOS NAVER Login SDK is upgraded to 5.2.x.
- iOS deployment target must be 15.0 or later. Xcode 16.0 or later is required by the iOS SDK.
- iOS login now prefers the NAVER app and falls back to the in-app browser. Set `loginBehavior` to `web` or `app` only when you need to override this behavior.
- Remove any machine-specific `org.gradle.java.home` value from the application project and configure JDK 17 through Flutter or Android Studio.

### iOS Migration from pre-2.1.0 to 2.1.0

#### 1. Update Info.plist

##### Before 2.1.0:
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

##### After 2.1.0:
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

#### 2. Update AppDelegate

##### Before 2.1.0:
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

##### After 2.1.0:
```swift
import NidThirdPartyLogin

@UIApplicationMain
class AppDelegate: FlutterAppDelegate {
    override func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        if (NidOAuth.shared.handleURL(url) == true) { // If the URL was passed from the Naver app
          return true
        }
        
        // Handle URLs coming from other apps
        return false
    }
}
```

#### 3. Migration Process

```bash
cd ios
pod deintegrate
pod install
flutter clean
flutter pub get
```

## Usage

### Types

#### NaverLoginResult
```dart
class NaverLoginResult {
  final NaverLoginStatus status;
  final NaverAccountResult? account;
}
```

#### NaverToken
```dart
class NaverToken {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final String expiresAt;
  
  bool isValid();
}
```

#### NaverAccountResult
```dart
class NaverAccountResult {
  final String id;
  final String nickname;
  final String name;
  final String email;
  final String gender;
  final String age;
  final String birthday;
  final String birthyear;
  final String profileImage;
  final String mobile;
  final String mobileE164;
}
```

#### NaverLoginStatus
```dart
enum NaverLoginStatus {
  loggedIn,
  loggedOut,
  error
}
```

### API Examples

#### Login
```dart
try {
  final NaverLoginResult res = await FlutterNaverLogin.logIn();
  if (res.status == NaverLoginStatus.loggedIn) {
    // Login successful
    final account = res.account;
    print('User name: ${account?.name}');
  }
} catch (error) {
  print('Login failed: $error');
}
```

#### Get Current Access Token
```dart
try {
  final NaverToken token = await FlutterNaverLogin.getCurrentAccessToken();
  if (token.isValid()) {
    // Use tokens for authentication; do not write them to logs.
    print('Token Type: ${token.tokenType}');
    print('Expires At: ${token.expiresAt}');
  }
} catch (error) {
  print('Failed to get token: $error');
}
```

#### Get Current Account
```dart
try {
  final NaverAccountResult account = await FlutterNaverLogin.getCurrentAccount();
  print('User name: ${account.name}');
  print('User email: ${account.email}');
  print('User profile: ${account.profileImage}');
} catch (error) {
  print('Failed to get account: $error');
}
```

#### Logout
```dart
try {
  final NaverLoginResult res = await FlutterNaverLogin.logOut();
  if (res.status == NaverLoginStatus.loggedOut) {
    // Logout successful
  }
} catch (error) {
  print('Logout failed: $error');
}
```

#### Logout and Delete Token
```dart
try {
  final NaverLoginResult res = await FlutterNaverLogin.logOutAndDeleteToken();
  if (res.status == NaverLoginStatus.loggedOut) {
    // Logout and token deletion successful
  }
} catch (error) {
  print('Logout and token deletion failed: $error');
}
```

## Troubleshooting

### iOS Issues

1. **CocoaPods Version Error**
   - Solution: Update your Podfile to specify the minimum deployment target:
   ```ruby
   platform :ios, '15.0'
   ```

2. **Build System Error**
   - Check that Flutter 3.41+, Xcode 16+, and iOS 15+ deployment targets are configured. Use the default Xcode build system.

3. **Linker Error**
   - Solution: Clean the build folder and rebuild:
   ```bash
   cd ios
   pod deintegrate
   pod install
   ```

### Android Issues

1. **Back Button Issue**
   - Use the standard Flutter activity and check that login cancellation returns control to the application.

2. **Proguard Issues**
   - Verify an actual release build with R8 enabled. Report the specific missing-class or keep-rule error rather than disabling shrinking globally.

## Contributing

Feel free to contribute to this project by submitting issues or pull requests.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
