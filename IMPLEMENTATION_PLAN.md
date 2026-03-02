# Swar Sadhana - Implementation Plan & Task List

## Overview
A Progressive Web App (PWA) built with Flutter Web and Firebase, designed for an Indian classical music teacher to manage 40 students with ease. The app provides specialized views for teachers and students, structured lesson plans, audio uploading/playback, and features a "Premium Modern Indian" design.

## Task Details

### Step 1: Scaffold & PWA Config
// turbo
1. Create a new Flutter web project inside `/home/shivaram/shivaram/antigravity/swarsadhana`.
2. Configure `web/manifest.json` for a standalone PWA (`"display": "standalone"`).
3. Set the PWA theme color to Deep Teal (`#1A4D4E`).
4. Link the Flutter project to Firebase using `flutterfire configure` explicitly targeting 'Web' only.

### Step 2: Database Schema (Firestore)
1. Install necessary packages: `firebase_core`, `cloud_firestore`, `firebase_storage`.
2. Create data models in Dart:
   - `Student` (`id`, `name`, `level`, `phone`, `total_practice_mins`)
   - `Lesson` (`id`, `student_id`, `raag_name`, `notes`, `date`, `audio_url`)
   - `Recording` (`id`, `title`, `category`, `file_url`)
3. Set up a `DatabaseService` class containing Firestore references and fetch/create logic.

### Step 3: Core Features
1. **Design System**: Define a global `ThemeData` employing warm saffron, deep teal, and cream colors, Inter/Outfit fonts, and glassmorphic translucent effects.
2. **Teacher Dashboard**: Build a directory showing all students, clickable to reveal lesson history, alongside a 'New Lesson' floating action button with integrated audio-clip upload mapping to Firebase Storage.
3. **Student Portal**: Add simple Phone OTP or Email login functionality with `firebase_auth`, a specialized view mapping to the user's specific lesson history, and integrate the `just_audio` package to build the player UI.
4. **PWA Install**: Write custom web/native interactions to reveal an 'Install App' banner/dialog. Explain iOS rules ("Add to Home Screen") gracefully.

### Step 4: Verification & Deploy
// turbo-all
1. Build application targeting HTML web renderer (`flutter build web --release --web-renderer html`).
2. Initialize Firebase Hosting in the root folder (`firebase init hosting`).
3. Deploy to production via `firebase deploy`.
4. Run integration tests on the generated URL via Antigravity Browser to verify PWA install capabilities.
