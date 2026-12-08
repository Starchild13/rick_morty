# 🛸 Rick & Morty Flutter Application

A modern, cross-platform Flutter application for exploring characters from the Rick and Morty universe using the official [Rick and Morty API](https://rickandmortyapi.com/).

Built using **Flutter 3**, **Material 3**, **Dio HTTP client**, and **Dart Isolates** for smooth 60+ FPS UI performance.

---

## 📸 Screenshots

| Home Screen | Character List Screen | Character Details Screen |
| :---: | :---: | :---: |
| <img src="assets/screenshots/home_screen.png" width="280" alt="Home Screen"/> | <img src="assets/screenshots/character_list_screen.png" width="280" alt="Character List Screen"/> | <img src="assets/screenshots/character_detail_screen.png" width="280" alt="Character Details Screen"/> |

---

## 📱 Features

- 🏠 **Home Screen Hub**: Welcoming landing page to start exploring the multiverse.
- 📜 **Infinite Scrolling Character List**: Seamlessly load and scroll through character pages automatically as you reach the bottom.
- 🔍 **Real-Time Search**: Instant character lookup by name with pagination safety.
- 🔄 **Pull-to-Refresh**: Pull down on the character list to refresh data.
- 📄 **Detailed Character Views**: Dedicated detail screen displaying avatar, status, species, gender, origin, and last known location.
- 🧭 **Unified Navigation**: Home buttons on List and Detail screens for instant one-tap navigation back to the Home screen.
- ⚡ **Background Isolate Parsing**: Heavy JSON decoding offloaded to background Dart isolates (`compute`) to prevent dropped UI frames.
- 🛡️ **Cross-Platform Readiness**: Configured for Android, macOS (with network sandbox entitlements enabled), iOS, Windows, Linux, and Web.

---

## 🏗️ Project Architecture & Structure

The codebase follows a modular clean architecture:

```
lib/
├── main.dart                   # Application entry point & MaterialApp configuration
├── model/
│   ├── ricky_morty_model.dart  # Character entity & background isolate JSON parsers
│   └── response_model.dart     # Paginated API response wrapper model
├── services/
│   └── api_service.dart        # Dio HTTP service client with base URL & isolate integration
├── screens/
│   ├── home_screen.dart        # Landing home screen with action buttons
│   ├── character_list_screen.dart # Paginated list screen with search & infinite scroll
│   └── character_detail_screen.dart # Character detail profile view
└── widgets/
    └── character_card.dart     # Reusable Material 3 character item card
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.27+ recommended)
- [Dart SDK](https://dart.dev/get-sdk) (^3.8.1)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/) with Flutter plugins installed
- **Android Development**: Java 21 (JDK 21) set in `android/gradle.properties`

---

### Installation & Setup

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/your-username/Rick_Morty.git
   cd Rick_Morty
   ```

2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the Application**:

   - **Android / iOS / Desktop**:
     ```bash
     flutter run
     ```
   - **Specific Device Target** (e.g. Chrome / macOS):
     ```bash
     flutter run -d macos
     flutter run -d chrome
     ```

4. **Build APK for Android**:
   ```bash
   flutter build apk --debug
   ```

---

## ⚙️ Configuration Notes

### Android Configuration
- `android/gradle.properties` configures `org.gradle.java.home` to use **JDK 21** (`jbr-21.0.9`), ensuring full compatibility with Gradle 8.12 and AGP 8.7.3.
- `android/app/build.gradle.kts` uses `flutter.ndkVersion` for automated NDK resolution.

### macOS Network Entitlements
- Network client entitlements (`com.apple.security.network.client`) are configured in `macos/Runner/DebugProfile.entitlements` and `macos/Runner/Release.entitlements` to allow HTTP/HTTPS requests through macOS sandboxing.

---

## 🛠️ Key Dependencies

| Package | Purpose |
| :--- | :--- |
| [`flutter`](https://flutter.dev) | SDK framework |
| [`dio`](https://pub.dev/packages/dio) | Powerful HTTP client for Dart/Flutter supporting timeouts & base options |
| [`cupertino_icons`](https://pub.dev/packages/cupertino_icons) | iOS-style iconography |

---

## 🧪 Testing

To run the Flutter unit and widget test suite:
```bash
flutter test
```

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
