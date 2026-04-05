# NewsFlow

Flutter mobile app that shows **top headlines by category** using [NewsAPI.org](https://newsapi.org/) (`/v2/top-headlines`). Built with a **layered layout** (models, services, screens, widgets) that maps cleanly to **FlutterFlow** custom code or API groups.

**Date last updated:** 2026-04-05  

**Repositorio:** [github.com/lopezmorera1409/NewsFlow](https://github.com/lopezmorera1409/NewsFlow)

## Features

- **Login** — email + password with non-empty validation (demo session, no backend).
- **Categories** — Technology, Business, Sports, Health, Science (grid, responsive column count).
- **News list** — image, title, description; pull-to-refresh; loading and error states.
- **Article detail** — title, image, description, truncated content, **open in browser** via `url_launcher`.

## API reference (official)

Top headlines support `country`, `category`, `apiKey`, `pageSize`, and more. Category must not be combined with `sources`. See the [Top headlines documentation](https://newsapi.org/docs/endpoints/top-headlines).

Example (US + category):

`GET https://newsapi.org/v2/top-headlines?country=us&category=technology&apiKey=YOUR_KEY`

## Project structure

```
lib/
  main.dart
  models/           # JSON → Dart (null-safe)
  services/         # Auth + NewsAPI HTTP
  screens/
  widgets/
test/
  widget_test.dart
```

## Setup

1. Install [Flutter](https://docs.flutter.dev/get-started/install) and run from this folder:

   ```bash
   flutter pub get
   ```

2. If platform folders (`android/`, `ios/`, …) are missing, generate them:

   ```bash
   flutter create .
   ```

3. Get a free API key from [newsapi.org](https://newsapi.org/).

4. Run with a compile-time API key (recommended — key is not committed):

   ```bash
   flutter run --dart-define=NEWS_API_KEY=your_key_here
   ```

   Optional: default country (ISO 3166-1 alpha-2), default `us`:

   ```bash
   flutter run --dart-define=NEWS_API_KEY=your_key --dart-define=NEWS_COUNTRY=us
   ```

   In **VS Code / Cursor**, copy `.vscode/launch.json.example` to `.vscode/launch.json`, put your key in `toolArgs`, and run **NewsFlow (Chrome + NewsAPI)**.  
   `.vscode/launch.json` is **gitignored** so the key is not committed.

5. **Flutter Web / Chrome:** some IDEs do not apply `toolArgs` (`--dart-define`) to web builds. If every category shows “Missing API key”, set **`kLocalNewsApiKey`** in `lib/config/news_api_credentials.dart` (see `news_api_credentials.example.dart`), then **stop the app and run again** (full restart, not only hot reload).

## Example JSON (trimmed)

Response shape parsed by `NewsResponse` / `Article`:

```json
{
  "status": "ok",
  "totalResults": 35,
  "articles": [
    {
      "source": { "id": null, "name": "Example" },
      "author": "Jane Doe",
      "title": "Headline",
      "description": "Short summary.",
      "url": "https://example.com/article",
      "urlToImage": "https://example.com/image.jpg",
      "publishedAt": "2026-04-05T12:00:00Z",
      "content": "Truncated body…"
    }
  ]
}
```

Error shape:

```json
{
  "status": "error",
  "code": "apiKeyInvalid",
  "message": "Your API key is invalid or incorrect."
}
```

## Tests

```bash
flutter test
```

## FlutterFlow notes

- Keep **API calls** in a dedicated service (here: `NewsApiService`) and **models** for responses; in FlutterFlow you can mirror this with **API calls + custom Dart models** or **custom actions**.
- Replace `AuthService` with **Firebase Auth** or **Supabase** when you need real accounts.

## License

Use for educational / university submission; verify NewsAPI [terms](https://newsapi.org/terms) for production use.
