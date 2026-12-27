# Desi Social — Flutter starter

This is the first cross-platform UI starter for Android and iOS.

## Included
- Welcome screen with DS branding
- Login choice: mobile + OTP or username + password
- Create account screen with public/private account choice
- Account recovery screen
- Google sign-in placeholder

## Important status
This is a UI starter, not a production-ready social network. Authentication, OTP delivery, Google sign-in, account recovery, face verification, posts, messaging, calls, notifications, moderation, and data storage are not connected yet. Do not collect real passwords or OTPs with this demo.

## Run on a computer with Flutter installed
1. Install Flutter SDK and Android Studio (Android) or Xcode on macOS (iOS).
2. In this folder run `flutter create .` then `flutter pub get`.
3. Run `flutter run` on a connected device/emulator.
4. Configure Firebase Authentication and Firestore; add platform config files before enabling real sign-in.

## Next build phase
Set up Firebase project, phone OTP authentication, email/password authentication, Google sign-in, secure recovery, then user profiles and social features. Face verification should use explicit consent and a trusted liveness/identity provider; do not store raw face images unnecessarily.
