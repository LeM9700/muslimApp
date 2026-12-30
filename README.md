# Deen – Coran, Hadith, Qibla

[![Download on the App Store](https://img.shields.io/badge/App_Store-Deen-0D96F6?logo=apple&logoColor=white)](https://apps.apple.com/us/app/deen-coran-hadith-qibla/id6817428500)

A Flutter app for daily practice: prayer times with notifications, the Quran with French translation and audio, a Qibla compass, a daily hadith with its source, a searchable hadith library and a daily quiz. Published on the App Store (iPhone, iPad, Apple silicon Macs). Free, no account, no ads, no data collected.

## Features

- **Prayer times** computed from the user's location (or a chosen city and calculation method), with per-prayer notifications and an optional reminder 10, 15 or 30 minutes before.
- **Quran**: 114 surahs in Uthmani script, verse-by-verse French translation, audio recitation, resume reading, surah search.
- **Qibla compass**: direction and distance to Mecca, with an alignment indicator.
- **Hadith of the day** in Arabic and French, with its authenticity grade and source; a library of 2,000+ hadiths by theme, searchable, readable offline once opened.
- **Daily quiz** at four levels, with points, streaks and statistics.
- Interface in French, English and Arabic.

## Architecture

```
lib/
├── screens/        UI, one screen per feature
├── controllers/    screen state (ChangeNotifier / provider)
├── services/       business logic: prayer schedule, notification planning, Qibla, quiz stats
├── repositories/   external sources and caches: AlAdhan, HadeethEnc, Quran.com, local hadith cache
└── models/
```

- **Hadith content**: [HadeethEnc.com](https://hadeethenc.com), displayed unmodified and credited wherever it appears, including in copied text.
- **Data sources**: AlAdhan (prayer times), Quran.com API (text, translation, audio), HadeethEnc and Sunnah.com (hadiths), Cloud Firestore for curated content.
- **Content moderation**: hadiths and quiz questions are only served once reviewed (`reviewed == true`). The [Firestore rules](firestore.rules) make all content read-only for the app and deny every other path by default.
- **Notifications**: `prayer_notification_planner.dart` computes the schedule as plain data, independently of the notification plugin, so the planning logic is unit-tested without a device.
- **Privacy**: no account and no analytics; preferences stay on the device (`shared_preferences`).

## Quality and delivery

- 96 unit and widget tests (`flutter test`): prayer notification planning, hadith features, hadith library.
- iOS release pipeline in GitHub Actions ([`ios-testflight.yml`](.github/workflows/ios-testflight.yml)): on a version tag, builds and signs the app on macOS and uploads it to TestFlight. Firebase configuration, signing certificate and provisioning profile come from encrypted repository secrets, never from the repository.

## Run locally

```bash
flutter pub get
cp .env.example .env   # Firebase keys of your own project
flutter run
```

Development notes (setup guides, audits, sprint checklists) are kept in [`notes/`](notes/). Privacy policy and support pages: [`docs/`](docs/).
