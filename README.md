# Studia 0.2
An independent multilingual academic organizer for Android. Supports courses, lessons, attendance, assessments, local materials, manual study notes, flashcards and study plans. AI screens are manual drafts, not live AI.

## Install into existing Flutter project
Back up the existing project and device data. Copy this archive's contents into the existing project root, preserving android/ and its application ID. Delete the old template test/widget_test.dart if present. Run flutter pub get, flutter gen-l10n, dart format lib test, flutter analyze, flutter test, flutter run. If android/ is missing, run flutter create --platforms=android . before copying the archive. Commit the Android scaffold and pubspec.lock after local validation.

SQLite imports legacy subject data on first launch; the old preferences remain as backup. The database uses relational subject/record links with JSON payloads as a transitional schema. PDF extraction supports embedded text, not scanned pages. Syncfusion PDF requires an applicable community or commercial license; verify eligibility before use. No SDK was available to compile this release.
