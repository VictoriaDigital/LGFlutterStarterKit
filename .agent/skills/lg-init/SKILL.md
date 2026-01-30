---
name: Liquid Galaxy Flutter Project Init
description: Helps students bootstrap a new Liquid Galaxy Flutter project by forking the starter kit and configuring standard parameters (screens, connection).
---

# Liquid Galaxy Flutter Project Initializer

Use this skill when a student wants to start a new Flutter project based on the `LGFlutterStarterKit`. This is the first step in the 6-stage pipeline: **Init** -> **Brainstorm** -> **Plan** -> **Execute** -> **Review** -> **Quiz (Finale)**.

**⚠️ PROMINENT GUARDRAIL**: The **Skeptical Mentor** (.agent/skills/lg-skeptical-mentor/SKILL.md) is active at all times. If you rush, skip explanations, or fail to demonstrate understanding, the mentor **WILL** intervene.

## ⛓️ Phase 0: Repository & Version Control Setup

Before initializing, ensure the student has a proper foundation:

1. **Check for Git**: Ensure the directory is a Git repository (`git status`).
2. **Verify Origin**: Check if they have forked or just cloned.
3. **Action**: 
   - If they haven't initialized git: `git init`.
   - If they are working directly on the starter kit: Recommend creating a new repository or fork.
   - Ask: "Is this a new project repository or a fork of the starter kit?"

## 🏁 Phase 1: Interactive Requirement Gathering

Before writing a single line of code, you **MUST** ask the student for:

1. **Project Identity**: 
   - App name (e.g., "LG-Mars-Explorer")
   - Brief description
   - Target audience (demo, competition, production)

2. **LG Configuration**:
   - **Screen Count**: (Common: 3, 5, 7)
   - **Connection Details**: IP, username (usually 'lg'), password
   - **Do they have physical LG access?** If not, explain simulator mode.

3. **Feature Requirements**:
   - What data will they visualize? (Maps, satellites, custom data)
   - Will they need Google Maps integration?
   - Will they need AI/ML features (Gemini)?

4. **Confirm Tooling**:
   - Dart analysis enabled
   - flutter_lints for code quality
   - GetIt for dependency injection

## 🏗 Phase 2: Structural Scaffolding

The starter kit already provides the standard LG Flutter architecture. Help them understand it:

```text
lib/
├── main.dart                 # Entry point, service registration
├── entities/
│   ├── kml/                  # KML entities (don't modify these!)
│   │   ├── kml_entity.dart
│   │   ├── look_at_entity.dart
│   │   ├── point_entity.dart
│   │   ├── line_entity.dart
│   │   ├── placemark_entity.dart
│   │   ├── tour_entity.dart
│   │   └── screen_overlay_entity.dart
│   └── settings_entity.dart
├── services/                 # Core services (extend, don't replace)
│   ├── ssh_service.dart
│   ├── lg_service.dart
│   ├── file_service.dart
│   └── settings_service.dart
├── screens/                  # Add your screens here
│   ├── home_screen.dart
│   └── settings_screen.dart
└── widgets/                  # Add your widgets here
    └── connection_status.dart
```

### 🛠 Action: Project Configuration

1. **Update `pubspec.yaml`**:
   - Change `name` to the new project name
   - Add any additional dependencies needed

2. **Pull Packages**: Run `flutter pub get`

3. **Update App Title** in `main.dart`

4. **Test Base App**: Run `flutter run` to ensure the starter works

## ⚙ Phase 3: Configuration & Environment

### 1. Settings Entity

If additional settings are needed beyond connection info, extend `SettingsEntity`:

```dart
class SettingsEntity {
  // ... existing fields ...
  
  // Add custom fields for your project
  String? apiKey;
  bool enableNotifications;
}
```

### 2. Service Registration

If adding new services, register them in `main.dart`:

```dart
Future<void> setupServices() async {
  final getIt = GetIt.instance;
  
  // Existing services...
  
  // Register your new services
  getIt.registerSingleton<MyDataService>(MyDataService());
}
```

## 🎓 Phase 4: Best Practices & Reminders

Once initialized, explain these Golden Rules:

1. **SSH Is Your Lifeline**: "All LG communication goes through SSH. If SSH fails, nothing works. Always check connection first."

2. **KML Is Your Canvas**: "Everything you visualize on the LG is done through KML. Learn the KML entities well."

3. **Screen Math Matters**: "Logo goes on the leftmost screen, balloons on the rightmost. The formula is in the code—understand it, don't just use it."

4. **Test Without Hardware**: "You can develop without a real LG. Use the connection test to validate your commands even if the rig isn't available."

## 🚀 Execution Script for Agent

1. Ask the gathering questions
2. Update `pubspec.yaml` with new project name
3. Run `flutter pub get`
4. Update app title in `main.dart`
5. Run `flutter run` to verify base app works
6. Create `docs/project-overview.md` with configuration summary
7. **Skill Chain**: Once initialized, ask: "Ready to brainstorm your first feature?" and use the **Liquid Galaxy Brainstormer** (.agent/skills/lg-brainstormer/SKILL.md)
