# 🧪 SpaceNews Core — Test Plan

## 1. 🎯 Objective

Validate that SpaceNews Core behaves correctly on Flutter Web in Google Chrome, integrates with Firebase and the Spaceflight News API, preserves user sessions, and remains responsive across common viewport sizes.

## 2. 🖥️ Target Environment

- Platform: Flutter Web
- Browser: Google Chrome
- Command: `flutter run -d chrome`
- Backend: Firebase Authentication and Cloud Firestore
- External API: Spaceflight News API v4

## 3. 📋 Test Cases

| ID | Area | Test | Expected Result |
|---|---|---|---|
| AUTH-01 | Registration | Submit valid name, email, and password | Firebase account and `users/{uid}` profile are created |
| AUTH-02 | Registration | Submit invalid or empty fields | Validation messages are displayed |
| AUTH-03 | Login | Sign in with valid credentials | Session is stored and Home opens |
| AUTH-04 | Login | Sign in with invalid credentials | Firebase error is shown without navigation |
| AUTH-05 | Password reset | Submit a registered email | Success snackbar appears and email is sent |
| SESSION-01 | Persistence | Reload after successful login | Splash redirects to Home after three seconds |
| SESSION-02 | Guest session | Open with no stored session | Splash redirects to Register |
| API-01 | Article feed | Open Home with internet access | Up to 20 articles are rendered |
| API-02 | Article details | Select a news card | Correct image, publisher, title, and summary appear |
| API-03 | API failure | Simulate unavailable API | Error state and retry action appear |
| FIRE-01 | User profile | Open Profile while authenticated | Active user data loads from `users/{uid}` |
| FIRE-02 | Edit profile | Update name and Instagram | Firestore data and Profile UI are updated |
| FAV-01 | Add favorite | Tap an unselected heart | `favorites/{articleId}` is created and heart turns red |
| FAV-02 | Prevent duplicate | Tap favorite repeatedly | No duplicate document is created |
| FAV-03 | Remove favorite | Tap a selected heart | Favorite document is removed in real time |
| FAV-04 | Favorite navigation | Open a favorite card | Article Detail opens |
| NOTIF-01 | Notification feed | Open Notification tab | Newest-first timeline is displayed |
| LOGOUT-01 | Logout | Press Logout | Firebase signs out, preferences clear, and Register opens |
| UI-01 | Responsive portrait | Test narrow Chrome viewport | No clipped content or RenderFlex overflow |
| UI-02 | Responsive landscape | Test wide/short viewport | Scrollable layout remains usable |
| UI-03 | Desktop web | Test 1280 px and wider | Content is centered with adaptive columns |

## 4. 🔁 Execution Procedure

1. Configure the intended Firebase Web project.
2. Enable Email/Password authentication.
3. Deploy Firestore rules appropriate for the test environment.
4. Run `flutter pub get`.
5. Start the app with `flutter run -d chrome`.
6. Execute test cases in order and record evidence.
7. Clear browser storage between independent session tests.

## 5. ✅ Exit Criteria

- All critical authentication, API, Firestore, favorite, and logout tests pass.
- No uncaught runtime exception occurs during the primary user journey.
- No visible overflow occurs in portrait, landscape, or desktop web layouts.
- Failed external requests produce a recoverable user-facing state.
