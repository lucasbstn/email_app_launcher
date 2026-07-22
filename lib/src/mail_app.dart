/// An email client installed on the device.
class MailApp {
  /// Human readable app name, e.g. `Gmail`.
  final String name;

  /// Platform specific identifier used to open the app:
  ///
  /// - Android: the application package name (e.g. `com.google.android.gm`)
  /// - iOS: the app's URL scheme (e.g. `googlegmail://`)
  /// - macOS: the absolute path of the `.app` bundle
  final String id;

  const MailApp({required this.name, required this.id});

  factory MailApp.fromMap(Map<Object?, Object?> map) =>
      MailApp(name: map['name']! as String, id: map['id']! as String);

  Map<String, String> toMap() => {'name': name, 'id': id};

  @override
  bool operator ==(Object other) =>
      other is MailApp && other.name == name && other.id == id;

  @override
  int get hashCode => Object.hash(name, id);

  @override
  String toString() => 'MailApp(name: $name, id: $id)';
}
