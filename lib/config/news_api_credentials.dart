/// Fallback API key when the IDE does **not** pass `--dart-define=NEWS_API_KEY=...`
/// (common with Flutter **Web** + Chrome from some debuggers).
///
/// Prefer running from terminal:
/// `flutter run -d chrome --dart-define=NEWS_API_KEY=tu_clave`
///
/// **Security:** For a public GitHub repo, leave this empty and use `--dart-define` only.
/// Rotate your key at https://newsapi.org/account if it was ever exposed.
const String kLocalNewsApiKey = '8bf90cc27133417dbd2fd99cec059d42';
