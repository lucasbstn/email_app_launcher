import Flutter
import UIKit

public class EmailAppLauncherPlugin: NSObject, FlutterPlugin {
  /// iOS cannot enumerate installed apps, so probe a curated list of known
  /// email clients via `canOpenURL`. The host app must declare these schemes
  /// (without `://`) in `LSApplicationQueriesSchemes`, see the README.
  private static let knownApps: [(name: String, scheme: String)] = [
    ("Apple Mail", "message://"),
    ("Gmail", "googlegmail://"),
    ("Outlook", "ms-outlook://"),
    ("Yahoo Mail", "ymail://"),
    ("Spark", "readdle-spark://"),
    ("Airmail", "airmail://"),
    ("Proton Mail", "protonmail://"),
    ("Fastmail", "fastmail://"),
    ("Superhuman", "superhuman://"),
    ("Edison Mail", "edisonmail://"),
    ("HEY", "hey://"),
    ("Spike", "spike://"),
  ]

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "email_app_launcher", binaryMessenger: registrar.messenger())
    let instance = EmailAppLauncherPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getMailApps":
      let apps = Self.knownApps.compactMap { app -> [String: String]? in
        guard let url = URL(string: app.scheme), UIApplication.shared.canOpenURL(url) else {
          return nil
        }
        return ["name": app.name, "id": app.scheme]
      }
      result(apps)
    case "openMailApp":
      guard let args = call.arguments as? [String: Any],
        let id = args["id"] as? String,
        let url = URL(string: id)
      else {
        result(FlutterError(code: "invalid_args", message: "Missing 'id' argument", details: nil))
        return
      }
      UIApplication.shared.open(url, options: [:]) { opened in
        result(opened)
      }
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
