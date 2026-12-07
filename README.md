Studia
A multilingual academic organizer and study companion built with Flutter.

Studia helps students organize their academic routine, centralize learning materials, track attendance and assessments, and prepare for exams. Its long-term goal is to turn academic content into personalized learning experiences through artificial intelligence.

The project is developed incrementally using AI-assisted software engineering, with an emphasis on maintainability, architectural evolution, automated testing and informed technical decisions.
Project status
Version 0.2.0 — Architecture & Foundation · Active development · Android-first

The current source baseline provides local academic management and basic document processing. Live AI features are planned, not yet integrated. Build and device validation are ongoing.
Features
Feature	Current status
Academic dashboard	Implemented
Semester and subject management	Implemented
Lesson records and notes	Implemented
Attendance tracking and minimum attendance alerts	Implemented
Assessment and grade records	Implemented
Local document and image import	Implemented
Embedded PDF text extraction	Implemented
Plain-text and Markdown import	Implemented
Flashcards and practice questions	Manual creation and review
Study plans	Manual task management
Summaries, tutor and supplementary content	Manual drafts
OCR, AI-generated content and semantic search	Planned


Implementation status refers to the source baseline, not a guarantee of completed acceptance testing.
Localization
Studia supports Brazilian Portuguese (pt_BR), English (en) and Spanish (es). Users can follow the device language or select an interface language manually. A separate study-output language preference is stored for future AI integration.

Translations are maintained in ARB files under lib/l10n/, including the base Portuguese fallback (pt). Flutter generates the localization classes from these resources.
Technology stack
Technology	Purpose
Flutter / Dart	Mobile application and UI
Material 3	UI components and visual foundation
Riverpod	Repository dependency injection
GoRouter	Root application navigation
SQLite / sqflite	Local academic data persistence
SharedPreferences	Application preferences and legacy migration
File Picker / Path Provider	Local material import and storage
Syncfusion Flutter PDF	Embedded PDF text extraction
Flutter localization / ARB / intl	Multilingual UI and date formatting
flutter_test / flutter_lints	Testing and static analysis
GitHub Actions	Automated checks and Android build workflow


Architecture
Studia follows a feature-oriented structure and is progressively evolving toward Clean Architecture. The current version separates application startup, localization, persistence, academic functionality and document extraction.
lib/
├── main.dart
├── app/
│   └── strings.dart
├── core/
│   └── academic_repository.dart
├── features/
│   ├── academic/
│   │   ├── academic_screen.dart
│   │   └── attendance.dart
│   └── materials/
│       └── material_extractor.dart
└── l10n/
    ├── app_en.arb
    ├── app_es.arb
    ├── app_pt.arb
    └── app_pt_BR.arb

test/
└── attendance_test.dart

docs/
├── ARCHITECTURE.md
└── ROADMAP.md

.github/workflows/
└── android.yml
The SQLite repository stores subjects and associated records using relational links and JSON payloads. The first-launch migration imports legacy subject data from SharedPreferences. Riverpod currently provides repository injection, while some UI state and nested navigation still use Flutter's native mechanisms. Typed domain entities, use cases and more granular state management are planned improvements.
Getting started
Prerequisites
- Flutter SDK with a compatible Dart version (see pubspec.yaml; baseline Dart constraint: >=3.4.0 <4.0.0).
- Android SDK and a configured emulator or physical Android device.
- Git.
Check the development environment:
flutter doctor -v
Clone the repository using its GitHub clone URL, then open its root directory. If the Android scaffold is missing, back up existing files before running flutter create --platforms=android ..
flutter pub get
flutter gen-l10n
flutter devices
flutter run
No AI API key is required for the current baseline.
Testing and code quality
dart format lib test
flutter analyze
flutter test
flutter build apk --debug
The initial unit tests cover empty attendance records, partial attendance and all-absent scenarios. The GitHub Actions workflow is configured to generate localizations, run static analysis and tests, and build a debug Android APK. Additional widget, migration, localization and document-processing tests are planned.
Development workflow
- main: stable baselines.
- develop: integration of upcoming changes, when used.
- feature/*: new functionality.
- fix/*: bug fixes.
- refactor/*: architectural improvements.
Use small, reviewable changes and Conventional Commits, for example:
feat(materials): add image text extraction
fix(l10n): add missing Portuguese fallback locale
test(academic): cover attendance edge cases
refactor(academic): introduce typed domain entities
AI-generated changes should be reviewed, tested and evaluated against project requirements before merging.
Roadmap
Milestone	Focus
0.2.1	Build validation, persistence and migration checks
0.2.2	Typed entities, repository contracts and use cases
0.2.3	Expanded automated test coverage
0.3	OCR and responsive document processing
0.4	Secure AI backend and automated summaries
0.5	Retrieval-augmented generation (RAG), embeddings and semantic search
0.6	Context-aware AI study tutor
0.7	Adaptive quizzes and spaced repetition


Milestones are proposed development targets and may change as the project evolves.
Current limitations and privacy
- Scanned PDFs and images are stored but do not yet support OCR.
- PowerPoint files can be imported but are not yet automatically transcribed.
- AI generation, cloud synchronization and automated recommendations are not yet integrated.
- Local academic data is not encrypted by the current application layer. Use synthetic or non-sensitive materials for development and testing.
- Removing a material record may leave its imported file in local storage.
- Do not commit credentials, signing keys, private academic materials or local databases.
- Syncfusion PDF usage is subject to its applicable licensing terms; verify eligibility before distribution.
Author and licensing
Developed by Rodrigo Alvares as an independent software engineering project.

No open-source license is granted by this README. Third-party dependencies remain subject to their respective licenses.