import 'mail_app.dart';

Future<List<MailApp>> getMailApps() async =>
    throw UnsupportedError('Desktop fallback is not available on this platform.');

Future<bool> openMailApp(String id) async =>
    throw UnsupportedError('Desktop fallback is not available on this platform.');
