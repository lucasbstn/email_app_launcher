import 'mail_app.dart';

/// Windows/Linux have no way to enumerate installed email clients or open one
/// without composing a new message, so these platforms are unsupported.
Future<List<MailApp>> getMailApps() async => const [];

Future<bool> openMailApp(String id) async => false;
