import Flutter
import UIKit
import NidThirdPartyLogin

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    #if DEBUG
    let environment = ProcessInfo.processInfo.environment
    if let clientId = environment["NAVER_TEST_CLIENT_ID"],
       let clientSecret = environment["NAVER_TEST_CLIENT_SECRET"],
       let urlScheme = Bundle.main.object(forInfoDictionaryKey: "NidUrlScheme") as? String {
      NidOAuth.shared.initialize(appName: "Flutter Naver Login Test",
                                clientId: clientId, clientSecret: clientSecret,
                                urlScheme: urlScheme)
      NidOAuth.shared.setLoginBehavior(.appPreferredWithInAppBrowserFallback)
    }
    #endif
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
