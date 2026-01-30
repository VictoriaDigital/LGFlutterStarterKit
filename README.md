# LG Flutter Starter Kit 🚀

A comprehensive Flutter starter kit for building Liquid Galaxy applications with an AI-powered 6-stage mentorship system.

## ✨ Features

- **Pre-built Services**: SSH, LG, File, and Settings services ready to use
- **Complete KML Library**: All KML entities you need (placemarks, tours, overlays, etc.)
- **Settings Page**: Connection configuration with test functionality
- **Connection Status**: Visual indicator of LG connection state
- **Demo App**: Working example with flyTo and KML demonstrations
- **6-Stage Agentic Mentor**: AI guidance from init to deployment

## 📁 Project Structure

```
LGFlutterStarterKit/
├── lib/
│   ├── entities/
│   │   ├── kml/                    # KML entities for Google Earth
│   │   │   ├── kml_entity.dart
│   │   │   ├── look_at_entity.dart
│   │   │   ├── point_entity.dart
│   │   │   ├── line_entity.dart
│   │   │   ├── placemark_entity.dart
│   │   │   ├── tour_entity.dart
│   │   │   └── screen_overlay_entity.dart
│   │   └── settings_entity.dart
│   ├── services/
│   │   ├── ssh_service.dart        # SSH connection management
│   │   ├── lg_service.dart         # Liquid Galaxy control
│   │   ├── file_service.dart       # File operations
│   │   └── settings_service.dart   # Persistent settings
│   ├── screens/
│   │   ├── home_screen.dart        # Main demo screen
│   │   └── settings_screen.dart    # LG configuration
│   ├── widgets/
│   │   └── connection_status.dart  # Status indicators
│   └── main.dart                   # App entry point
├── .agent/                         # AI mentor system
│   ├── skills/                     # Mentor skills
│   └── workflows/                  # Custom workflows
├── docs/                           # Documentation
│   └── plans/                      # Implementation plans
├── test/                           # Unit tests
└── pubspec.yaml                    # Dependencies
```

## 🚀 Quick Start

### 1. Clone and Setup

```bash
git clone https://github.com/your-username/LGFlutterStarterKit.git
cd LGFlutterStarterKit
flutter pub get
```

### 2. Configure LG Connection

Run the app and go to Settings:
- **IP**: Your LG master IP (e.g., `192.168.1.100`)
- **Username**: Usually `lg`
- **Password**: Your LG password
- **Port**: Usually `22`
- **Screens**: Number of screens in your rig (3, 5, 7, etc.)

### 3. Test Connection

Press "Test Connection" to verify everything works.

### 4. Start Building!

Use the AI mentor system to guide your development:
```bash
# In your AI assistant, say:
"I want to start a new LG Flutter project"
```

## 🧠 The 6-Stage AI Mentor System

This starter kit includes an AI-powered mentorship system to guide you through development:

| Stage | Skill | Purpose |
|-------|-------|---------|
| 1 | **lg-init** | Project setup and configuration |
| 2 | **lg-brainstormer** | Feature ideation and architecture |
| 3 | **lg-plan-writer** | Implementation planning |
| 4 | **lg-exec** | Guided coding with explanations |
| 5 | **lg-code-reviewer** | Code review and best practices |
| 6 | **lg-quiz-master** | Knowledge verification |

The **Skeptical Mentor** is always active to ensure you understand what you're building, not just copy-pasting code.

## 📍 Core Concepts

### Screen Layout Math

```dart
// For N screens (e.g., 5):
// Physical layout: [5] [4] [1] [2] [3]
// Screen 1 is center (master), others wrap around

int logoScreen = (screenAmount / 2).floor() + 2;     // Most left
int balloonScreen = (screenAmount / 2).floor() + 1;  // Most right
```

### LG Commands via query.txt

```dart
// Fly to location
await lgService.flyTo(LookAtEntity(
  lat: 41.3851,
  lng: 2.1734,
  range: '50000',
  tilt: '60',
  heading: '0',
));

// Start a tour
await lgService.startTour('MyTour');

// Stop tour
await lgService.stopTour();
```

### Sending KML

```dart
final placemark = PlacemarkEntity.simple(
  id: 'my-marker',
  name: 'My Location',
  lat: 41.3851,
  lng: 2.1734,
);

final kml = KMLEntity(
  name: 'MyKML',
  content: placemark.tag,
);

await lgService.sendKml(kml);
```

## 🔧 Dependencies

```yaml
dependencies:
  ssh2: ^2.3.0              # SSH connections
  shared_preferences: ^2.2.2 # Settings persistence
  get_it: ^7.6.4            # Dependency injection
  provider: ^6.1.1          # State management
  google_maps_flutter: ^2.5.0 # Optional: Maps integration
  http: ^1.1.0              # API calls
  path_provider: ^2.1.1     # File paths
```

## 🎓 Best Practices

1. **Server-Side Logic**: The LG master controls all screens. Your app sends commands, not direct screen updates.

2. **Bezel-Aware Design**: Don't put important content at screen edges—bezels will hide it.

3. **Local Testing**: Use `?screen=N` query params to simulate multiple screens in browser/emulator.

4. **KML Refresh**: Call `lgService.setRefresh()` once to enable auto-refresh on slaves for dynamic updates.

## 📚 Resources

- [Liquid Galaxy Documentation](https://liquidgalaxy.github.io/)
- [KML Reference](https://developers.google.com/kml/documentation/kmlreference)
- [Flutter SSH Package](https://pub.dev/packages/ssh2)

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 🙏 Acknowledgments

This project wouldn't exist without these amazing resources:

### Inspiration & Patterns
- **[LGWebStarterKit](https://github.com/LiquidGalaxyLAB/LGWebStarterKit)** by Victor Sanchez-Belmar - The original web starter kit with the 6-stage agentic mentor system that inspired this Flutter version
- **[SatNOGS-Visualization-Tool](https://github.com/LiquidGalaxyLAB/SatNOGS-Visualization-Tool)** (11⭐) - Service architecture and KML entity patterns
- **[lg_controller](https://github.com/LiquidGalaxyLAB/lg_controller)** (5⭐) - BLoC patterns and UI components
- **[LG-Gemma-AI-Touristic-info-tool](https://github.com/LiquidGalaxyLAB/LG-Gemma-AI-Touristic-info-tool)** (5⭐) - AI integration patterns
- **[LG-Space-Visualizations](https://github.com/LiquidGalaxyLAB/LG-Space-Visualizations)** (6⭐) - Tour and animation patterns

### Community
- [Liquid Galaxy Project](https://www.liquidgalaxy.eu/) - For building an incredible platform
- Google Summer of Code contributors who created the original Flutter apps

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Built with ❤️ for the Liquid Galaxy community**

*Inspired by LGWebStarterKit • Patterns from SatNOGS & lg_controller*
