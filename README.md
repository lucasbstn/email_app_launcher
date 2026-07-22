# email_app_launcher

List the email apps installed on the device and open the one the user picks.
A modern replacement for the unmaintained `open_mail_app`, with Swift Package
Manager support on iOS/macOS. No UI included — present the list however you
like.

Typical use case: after your app sends the user a verification or magic-link
email, offer an "Open email app" button.

## Installation

```sh
flutter pub add email_app_launcher
```

Or add it to your `pubspec.yaml` manually:

```yaml
dependencies:
  email_app_launcher: ^1.0.0
```

On iOS there is one required `Info.plist` addition — see
[Setup](#setup) below. Android and macOS need no configuration.

## Usage

```dart
import 'package:email_app_launcher/email_app_launcher.dart';

final apps = await EmailAppLauncher.getMailApps();
// Show `apps` in your own picker (bottom sheet, dialog, ...), then:
final opened = await EmailAppLauncher.openMailApp(selectedApp);
```

A complete runnable app (list of installed clients, tap to open) is in
[`example/`](example/lib/main.dart).

## API

- `EmailAppLauncher.getMailApps()` → `Future<List<MailApp>>` — the email
  clients installed on the device.
- `EmailAppLauncher.openMailApp(MailApp app)` → `Future<bool>` — opens the
  given app; returns `true` if it could be opened.
- `MailApp` — one installed client:
  - `name`: human-readable label to show the user (e.g. `Gmail`)
  - `id`: platform-specific identifier used to open the app (Android: package
    name, iOS: URL scheme, macOS: `.app` bundle path)

## Platform behavior

| Platform | `getMailApps()` | `openMailApp()` |
|---|---|---|
| Android | All apps in the `APP_EMAIL` launcher category plus `mailto:` handlers | Launches the app by package name |
| iOS | Known email apps detected via `canOpenURL` (see setup below) | Opens the app's URL scheme |
| macOS | All registered `mailto:` handlers (macOS 12+; default handler only before) | Launches the `.app` bundle |
| Web / Windows / Linux | Unsupported — returns an empty list | Does nothing, returns `false` |

Web, Windows and Linux can neither enumerate installed email clients nor open
one without composing a new message (`mailto:`), so they are intentionally
no-ops. The calls are still safe to make — no exceptions are thrown.

## Setup

### Android

Nothing to do — the plugin ships the required `<queries>` declarations
(package visibility, Android 11+) and they are merged into your app's
manifest.

### iOS

iOS cannot enumerate installed apps; the plugin probes a curated list of
known email clients. Your app must declare the schemes it wants to query in
`ios/Runner/Info.plist`:

```xml
<key>LSApplicationQueriesSchemes</key>
<array>
	<string>message</string>
	<string>googlegmail</string>
	<string>ms-outlook</string>
	<string>ymail</string>
	<string>readdle-spark</string>
	<string>airmail</string>
	<string>protonmail</string>
	<string>fastmail</string>
	<string>superhuman</string>
	<string>edisonmail</string>
	<string>hey</string>
	<string>spike</string>
</array>
```

Schemes not listed there will report as not installed (`message` is Apple
Mail).

### macOS

Nothing to do. If your app is sandboxed and you want opening the client to
work reliably, keep the default sandbox entitlements — launching another app
via `NSWorkspace` is allowed.

## License

[MIT](LICENSE) © Lucas Bastien
