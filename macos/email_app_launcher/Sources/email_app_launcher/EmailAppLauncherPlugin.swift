import Cocoa
import FlutterMacOS

public class EmailAppLauncherPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "email_app_launcher", binaryMessenger: registrar.messenger)
    let instance = EmailAppLauncherPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getMailApps":
      result(getMailApps())
    case "openMailApp":
      guard let args = call.arguments as? [String: Any], let id = args["id"] as? String else {
        result(FlutterError(code: "invalid_args", message: "Missing 'id' argument", details: nil))
        return
      }
      openMailApp(path: id, result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  /// All applications registered as handlers for `mailto:` URLs. The `id` is
  /// the absolute path of the `.app` bundle.
  private func getMailApps() -> [[String: String]] {
    let mailto = URL(string: "mailto:")!
    let appUrls: [URL]
    if #available(macOS 12.0, *) {
      appUrls = NSWorkspace.shared.urlsForApplications(toOpen: mailto)
    } else {
      appUrls = NSWorkspace.shared.urlForApplication(toOpen: mailto).map { [$0] } ?? []
    }
    return appUrls.map { url in
      let name = FileManager.default.displayName(atPath: url.path)
        .replacingOccurrences(of: ".app", with: "")
      return ["name": name, "id": url.path]
    }
  }

  private func openMailApp(path: String, result: @escaping FlutterResult) {
    let appUrl = URL(fileURLWithPath: path)
    NSWorkspace.shared.openApplication(at: appUrl, configuration: NSWorkspace.OpenConfiguration()) {
      app, error in
      DispatchQueue.main.async {
        result(error == nil && app != nil)
      }
    }
  }
}
