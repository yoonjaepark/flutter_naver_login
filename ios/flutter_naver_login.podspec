#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_naver_login.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flutter_naver_login'
  s.version          = '2.2.0'
  s.summary          = 'A Flutter plugin for the NAVER Login SDKs.'
  s.description      = <<-DESC
A Flutter plugin for using the native NAVER Login SDKs on Android and iOS.
                       DESC
  s.homepage         = 'https://github.com/yoonjaepark/flutter_naver_login'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'yoonjaepark' => 'https://github.com/yoonjaepark' }
  s.source           = { :path => '.' }
  s.source_files = 'flutter_naver_login/Sources/flutter_naver_login/**/*.swift'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }

  # 네이버 로그인 라이브러리
  s.dependency 'NidThirdPartyLogin', '~> 5.2.0'

  s.swift_version = '5.0'

  # If your plugin requires a privacy manifest, for example if it uses any
  # required reason APIs, update the PrivacyInfo.xcprivacy file to describe your
  # plugin's privacy impact, and then uncomment this line. For more information,
  # see https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
  s.resource_bundles = {'flutter_naver_login_privacy' => ['flutter_naver_login/Sources/flutter_naver_login/PrivacyInfo.xcprivacy']}
end
