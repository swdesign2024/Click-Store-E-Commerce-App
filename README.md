# Click Store

A professional, cross-platform e-commerce mobile application built with **Flutter** and **Riverpod**. Click Store delivers a clean, responsive, and modern shopping experience, featuring a polished onboarding flow, product browsing, detailed product views, and a user profile section — all backed by a scalable, well-structured architecture.

> 📱 Designed with a consistent color palette, reusable UI components, smooth animations, and Arabic localization support.

---

## ✨ Key Features

- **Professional & Responsive UI** — carefully crafted screens that adapt across device sizes.
- **Authentication Flow** — Splash, Login, and Sign Up screens with social login options and validation.
- **Product Discovery** — Home screen with carousel banners, categories, and featured products.
- **Product Details** — Dedicated product screen with images, descriptions, and pricing.
- **User Profile** — Manage account information and preferences.
- **Reusable Components** — Custom buttons, text fields, and app logo widgets for consistency.
- **Smooth Animations** — Built-in transitions and shimmer loading states for a premium feel.
- **Localization** — Arabic language support via `flutter_localizations` and the Cairo font.
- **Offline Awareness** — Connectivity monitoring and secure local storage.

---

## 🛠️ Technologies Used

| Category            | Technology / Package                                   |
|---------------------|--------------------------------------------------------|
| Framework           | Flutter (SDK `>=3.3.0 <4.0.0`), Dart                  |
| State Management    | `flutter_riverpod`                                     |
| Networking          | `dio`, `connectivity_plus`                             |
| UI & Animation      | `flutter_carousel_widget`, `shimmer`, `cached_network_image`, `flutter_animate` |
| Local Storage       | `shared_preferences`, `flutter_secure_storage`         |
| Utilities           | `url_launcher`, `intl`, `flutter_localizations`        |
| Icons & Fonts       | `cupertino_icons`, Cairo font                          |
| Code Quality        | `flutter_lints`, `flutter_launcher_icons`             |

---

## 📸 Screenshots

| Screen                | Preview                                                   |
|-----------------------|-----------------------------------------------------------|
| Splash Screen         | ![Splash Screen](Screenshots/Splash_screen.jpg)           |
| Login Screen          | ![Login Screen](Screenshots/Login_Screen.jpg)             |
| Home Screen           | ![Home Screen](Screenshots/Home_Screen.jpg)               |
| Product Screen        | ![Product Screen](Screenshots/Product_Screen.jpg)         |
| Profile Screen        | ![Profile Screen](Screenshots/Profile_Screen.jpg)         |

---

## 🚀 Quick Start

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>=3.3.0 <4.0.0`)
- Dart SDK
- Android Studio / VS Code with the Flutter plugin
- An Android/iOS emulator or a physical device

Verify your installation:

```bash
flutter doctor
```

### Installation & Run

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd click_store_ecommerce_app/click_store
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the app**

   ```bash
   flutter run
   ```

   Additional run modes:

   ```bash
   flutter run --debug    # development with hot reload
   flutter run --release  # production mode
   ```

### Build for Production

```bash
flutter build apk         # Android APK
flutter build appbundle   # Android App Bundle
flutter build ios         # iOS
flutter build web         # Web
```

### Running Tests

```bash
flutter test
```

---

## 📂 Project Structure

```
click_store/
├── lib/
│   ├── components/        # Reusable widgets (buttons, text fields, logo)
│   ├── constants/         # App colors and theme constants
│   ├── models/            # Data models
│   ├── screens/           # App screens (splash, login, home, product, profile)
│   └── main.dart          # Application entry point
├── assets/
│   ├── images/
│   ├── icons/
│   └── font/
├── test/
├── pubspec.yaml
└── README.md
```

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Commit your changes
4. Open a Pull Request

---

## 📄 License

This project is intended for educational and demonstration purposes.

---

**Built with Flutter & Riverpod** · Version `1.0.0`
