# 📋 SpaceNews Core — Requirement Checklist

This checklist maps the assignment requirements to the implemented source files.

## ✅ Functional Requirements

| ID | Requirement | Implementation | Status |
|---|---|---|:---:|
| FR-01 | Splash logo and progress indicator | `lib/screens/splash/splash_page.dart` | ✅ |
| FR-02 | Exact three-second splash delay | `Future.delayed(const Duration(seconds: 3))` | ✅ |
| FR-03 | SharedPreferences session check | `lib/services/session_service.dart` | ✅ |
| FR-04 | Firebase user registration | `AuthService.register()` | ✅ |
| FR-05 | Firestore user profile creation | `users/{uid}` document | ✅ |
| FR-06 | Firebase email/password login | `AuthService.login()` | ✅ |
| FR-07 | Password-reset email | `sendPasswordResetEmail()` | ✅ |
| FR-08 | Post-registration welcome screen | `lib/screens/auth/welcome_page.dart` | ✅ |
| FR-09 | Spaceflight News API integration | `lib/services/api_service.dart` | ✅ |
| FR-10 | Headline and article feed | `lib/screens/home/home_tab.dart` | ✅ |
| FR-11 | Article detail page | `lib/screens/detail/detail_page.dart` | ✅ |
| FR-12 | Firestore favorite creation/removal | `lib/services/favorite_service.dart` | ✅ |
| FR-13 | Duplicate favorite prevention | Article ID used as document ID | ✅ |
| FR-14 | Real-time favorites | Firestore snapshot stream | ✅ |
| FR-15 | Notification feed | `lib/screens/notification/notification_page.dart` | ✅ |
| FR-16 | Firestore profile loading | `AuthService.getProfile()` | ✅ |
| FR-17 | Name and Instagram editing | `AuthService.updateProfile()` | ✅ |
| FR-18 | Firebase logout | `AuthService.signOut()` | ✅ |
| FR-19 | Session clearing on logout | `SharedPreferences.clear()` | ✅ |
| FR-20 | Route stack removal after logout | `pushAndRemoveUntil()` | ✅ |

## 🎨 UI and Engineering Requirements

| Requirement | Evidence | Status |
|---|---|:---:|
| Material 3 | `ThemeData(useMaterial3: true)` | ✅ |
| Responsive Flutter Web UI | Constrained layouts and adaptive grids | ✅ |
| Reusable widgets | `lib/widgets/` | ✅ |
| Provider state management | `lib/providers/` | ✅ |
| Null safety | Dart sound null-safety syntax | ✅ |
| Cached network images | `NetworkImageView` | ✅ |
| Rounded cards and buttons | Centralized in `AppTheme` | ✅ |
| Clean folder structure | Models, services, providers, screens, widgets, utils | ✅ |

## 📦 Required Packages

| Package | Present |
|---|:---:|
| `firebase_core` | ✅ |
| `firebase_auth` | ✅ |
| `cloud_firestore` | ✅ |
| `shared_preferences` | ✅ |
| `http` | ✅ |
| `provider` | ✅ |
| `cached_network_image` | ✅ |

---

**Overall status:** ✅ All specified application requirements are represented in the implementation.
