# Flutter GetX API Integration

A Flutter starter showing how to structure REST API calls with GetX in an MVVM layout: a network layer with typed exceptions, repositories, view models, named routes, token persistence and translations. The sample flow is a login against the public [reqres.in](https://reqres.in) API.

![Flutter](.github/badges/flutter-3-x.svg)
![Dart](.github/badges/dart-3-5.svg)
![GetX](.github/badges/getx-4-6.svg)
![Platforms](.github/badges/platform-android-ios.svg)
![License](.github/badges/license-mit.svg)

## Features

- **Splash screen** that reads the saved token from `shared_preferences` and routes to Home or Login after 3 seconds.
- **Login** with form validation and focus handling; `LoginViewModel` (GetX controller) posts the credentials to `https://reqres.in/api/login`, shows a loading state through `Obx`, and stores the returned token.
- **Logout** from the Home screen clears the token and returns to Login.
- **Network layer**: `BaseApiServices` interface with an `http`-based `NetworkApiServices` (GET / POST, 10-second timeout) that maps failures to `InternetException`, `RequestTimOut` and `FetchDataException`.
- **Named routes** with GetX transitions (`GetPage`).
- **Translations** via GetX `Translations` (English and Urdu keys).
- Snackbar and toast helpers (`Get.snackbar`, `fluttertoast`).

## Tech stack

- Flutter, Dart 3.5+
- `get` for state, routing and translations
- `http` for networking
- `shared_preferences` for the auth token
- `fluttertoast`

## Project structure

```
lib/
├── main.dart                     # GetMaterialApp, routes, translations
├── data/
│   ├── app_exception.dart        # Typed exceptions
│   ├── network/                  # BaseApiServices + http implementation
│   └── response/                 # ApiResponse wrapper and Status enum
├── models/login/                 # UserModel (token)
├── repository/login_repository/  # Login API call
├── view_models/controller/       # LoginViewModel, UserPreferences
├── view/                         # Splash, login, home screens, splash service
├── res/                          # App URLs, routes, colours, assets, translations, widgets
└── utils/utils.dart              # Focus, toast and snackbar helpers
```

## Getting started

Requirements: Flutter SDK with Dart 3.5 or newer.

```bash
git clone https://github.com/Moinvyrn/Flutter-GetX-API-Integration.git
cd Flutter-GetX-API-Integration
flutter pub get
flutter run
```

To log in, use reqres.in's documented test user (`eve.holt@reqres.in` / `cityslicka`). Change the base URL in `lib/res/app_url/app_url.dart` to point the app at your own API.

## License

Released under the [MIT License](LICENSE).

## About

Built by **Mueen Aly**, mobile developer (Flutter, Swift, Kotlin).
Portfolio: [portfolio.mwien.com](https://portfolio.mwien.com) · GitHub: [@Moinvyrn](https://github.com/Moinvyrn)
