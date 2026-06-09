/// Global, compile-time configuration flags.
class AppConfig {
  const AppConfig._();

  /// Whether to use the Firebase backend.
  ///
  /// Defaults to `false` so the app runs end-to-end with in-memory data and no
  /// configuration. Enable it at build time once you have run
  /// `flutterfire configure`:
  ///
  /// ```sh
  /// flutter run --dart-define=USE_FIREBASE=true
  /// ```
  static const bool useFirebase = bool.fromEnvironment(
    'USE_FIREBASE',
    defaultValue: false,
  );
}
