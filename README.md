# 🚀 SpaceNews Core

<p align="center">
  <img src="assets/img/ecommerce.jpg" width="180" alt="SpaceNews Core Logo">
</p>

<p align="center">
  <b>🌍 Advanced International News Portal</b>
</p>

<p align="center">
  A modern Flutter Web application for discovering the latest stories in spaceflight,<br>
  science, exploration, and the international space industry.
</p>

<p align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?style=for-the-badge&logo=flutter)
![Firebase](https://img.shields.io/badge/Firebase-Enabled-orange?style=for-the-badge&logo=firebase)
![Firestore](https://img.shields.io/badge/Firestore-Realtime-yellow?style=for-the-badge&logo=firebase)
![Provider](https://img.shields.io/badge/Provider-State_Management-purple?style=for-the-badge)
![API](https://img.shields.io/badge/Spaceflight-News_API-green?style=for-the-badge)
![License](https://img.shields.io/badge/License-Educational-red?style=for-the-badge)

</p>

---

## 🛰️ About

**SpaceNews Core** is an advanced international news portal built with Flutter and Firebase. It provides a clean, responsive reading experience and real-time access to space-related international news from the [Spaceflight News API](https://spaceflightnewsapi.net/).

The project combines Firebase Authentication, Cloud Firestore, Provider state management, SharedPreferences session persistence, and a premium Material 3 interface in a structured Flutter application suitable for academic assessment and portfolio presentation.

---

## ✨ Features

- ✅ Three-second splash screen with session handling
- 🔐 Firebase Authentication
- 📝 User registration and Firestore profile creation
- 🔑 Secure user login
- 📧 Forgot-password email workflow
- 👋 Personalized welcome experience
- 📰 Dynamic international space news feed
- 🌟 Headline news banner
- 📖 Responsive article detail page
- ❤️ Favorite article management
- ⚡ Firestore real-time synchronization
- 🔔 Local notification feed
- 👤 User profile display and editing
- 💾 SharedPreferences login session
- 🚪 Secure logout and route cleanup
- 📱 Responsive Material 3 design for Flutter Web

---

## 🏗️ Architecture

SpaceNews Core uses a clear separation of responsibilities:

```text
UI Screens & Reusable Widgets
            │
            ▼
     Provider State Layer
            │
            ▼
 Services: Firebase • Firestore • REST API • SharedPreferences
            │
            ▼
      Models & External Data
```

### Core principles

- 🧩 Reusable widget composition
- 🛡️ Sound null safety
- 📦 Provider-based state management
- 🔌 Service-oriented external integrations
- 🎨 Centralized Material 3 design system
- 📐 Responsive layouts for web and mobile-sized viewports

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| 💙 Flutter & Dart | Cross-platform application framework |
| 🔥 Firebase Authentication | Registration, login, password recovery, and logout |
| ☁️ Cloud Firestore | User profiles and real-time favorites |
| 💾 SharedPreferences | Persistent login session state |
| 🧠 Provider | Application state management |
| 🌐 HTTP | REST API communication |
| 🖼️ CachedNetworkImage | Efficient remote image loading and caching |
| 🎨 Material 3 | Modern visual system and responsive components |

---

## 🌐 API Source

SpaceNews Core retrieves its article feed from:

```text
https://api.spaceflightnewsapi.net/v4/articles/?limit=20
```

API documentation: [Spaceflight News API](https://spaceflightnewsapi.net/)

---

## 🖥️ Application Screens

| Screen | Description |
|---|---|
| 🚀 Splash | Displays branding and restores the login session |
| 📝 Register | Creates a Firebase account and Firestore profile |
| 🔑 Login | Authenticates an existing user |
| 📧 Forgot Password | Sends a Firebase password-reset email |
| 👋 Welcome | Introduces the application after registration |
| 🏠 Home | Displays headline and latest space news |
| 📖 Detail | Presents the full article summary and favorite action |
| ❤️ Favorite | Shows Firestore favorites in real time |
| 🔔 Notification | Displays a timeline of news notifications |
| 👤 Profile | Loads and updates the active user's profile |

---

## 📁 Project Structure

```text
SpaceNews-Core/
├── assets/
│   └── img/
│       └── ecommerce.jpg
├── docs/
│   ├── AUDIT_REPORT.md
│   ├── REQUIREMENT_CHECKLIST.md
│   ├── TEST_PLAN.md
│   └── TEST_REPORT.md
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart
│   ├── models/
│   │   ├── article_model.dart
│   │   └── user_profile.dart
│   ├── providers/
│   │   ├── article_provider.dart
│   │   └── auth_provider.dart
│   ├── services/
│   │   ├── api_service.dart
│   │   ├── auth_service.dart
│   │   ├── favorite_service.dart
│   │   └── session_service.dart
│   ├── screens/
│   │   ├── auth/
│   │   ├── detail/
│   │   ├── favorite/
│   │   ├── home/
│   │   ├── notification/
│   │   ├── profile/
│   │   └── splash/
│   ├── utils/
│   │   ├── app_theme.dart
│   │   └── validators.dart
│   └── widgets/
│       ├── app_logo.dart
│       ├── article_card.dart
│       ├── auth_shell.dart
│       └── network_image_view.dart
├── web/
├── pubspec.yaml
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter 3.x
- Dart SDK compatible with `pubspec.yaml`
- Google Chrome
- A configured Firebase project with Authentication and Firestore enabled

### Installation

```bash
git clone https://github.com/HenokhYeremia/Pab-SpaceNews-Core.git
cd Pab-SpaceNews-Core
flutter pub get
flutter run -d chrome
```

> 🔥 Ensure the Firebase Web configuration in `lib/firebase_options.dart` belongs to the intended Firebase project. Enable Email/Password authentication and create the required Firestore security rules before functional testing.

---

## 🧪 Testing

The project documentation defines functional coverage for:

- 🔐 Authentication Test
- 💾 Session Test
- 🌐 API Test
- ☁️ Firestore Test
- ❤️ Favorite Test
- 🚪 Logout Test

See the detailed [Test Plan](docs/TEST_PLAN.md) and current [Test Report](docs/TEST_REPORT.md).

---

## ✅ Assignment Compliance

| Requirement | Status |
|---|:---:|
| Splash Screen | ✅ |
| Authentication | ✅ |
| Firestore | ✅ |
| SharedPreferences | ✅ |
| News API | ✅ |
| Favorites | ✅ |
| Notifications | ✅ |
| Profile | ✅ |
| Logout | ✅ |

For the complete mapping, see [Requirement Checklist](docs/REQUIREMENT_CHECKLIST.md).

---

## 📚 Project Documentation

- 📋 [Requirement Checklist](docs/REQUIREMENT_CHECKLIST.md)
- 🧪 [Test Plan](docs/TEST_PLAN.md)
- 📊 [Test Report](docs/TEST_REPORT.md)
- 🔍 [Audit Report](docs/AUDIT_REPORT.md)

---

## 👨‍💻 Author

**Henokh Yeremia**

🌐 GitHub: [github.com/HenokhYeremia](https://github.com/HenokhYeremia)

---

<p align="center">
  Built with 💙 using Flutter, Firebase, and a passion for space exploration. 🚀
</p>
