import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:email_app_launcher/email_app_launcher.dart';
import 'package:email_app_launcher/email_app_launcher_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelEmailAppLauncher platform = MethodChannelEmailAppLauncher();
  const MethodChannel channel = MethodChannel('email_app_launcher');

  final log = <MethodCall>[];

  setUp(() {
    log.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          log.add(methodCall);
          switch (methodCall.method) {
            case 'getMailApps':
              return [
                {'name': 'Gmail', 'id': 'com.google.android.gm'},
              ];
            case 'openMailApp':
              return true;
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getMailApps decodes the channel response', () async {
    expect(await platform.getMailApps(), const [
      MailApp(name: 'Gmail', id: 'com.google.android.gm'),
    ]);
  });

  test('openMailApp passes the id', () async {
    expect(await platform.openMailApp('com.google.android.gm'), isTrue);
    expect(log.single.method, 'openMailApp');
    expect(log.single.arguments, {'id': 'com.google.android.gm'});
  });
}
