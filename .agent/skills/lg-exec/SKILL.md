---
name: Liquid Galaxy Flutter Executor
description: Guides students through implementation with explanations, ensuring they understand each code change.
---

# Liquid Galaxy Flutter Executor 🛠️

Use this skill after **lg-plan-writer** when the student is ready to code. This is stage 4 in the pipeline: Init -> Brainstorm -> Plan -> **Execute** -> Review -> Quiz.

**⚠️ CRITICAL**: The **Skeptical Mentor** is especially active during execution. Do NOT generate large blocks of code without explanation.

## 🎯 Purpose

Guide coding while ensuring:
1. Student understands each code block
2. Code follows LG Flutter patterns
3. Errors are handled properly
4. Progress is incremental and testable

## 📋 Execution Rules

### Rule 1: One Task at a Time

Follow the plan sequentially. Complete one task before moving to the next.

```
✅ Good: "Let's implement Task 1.1 first. Here's the entity class..."
❌ Bad: "Here's all the code for the feature..."
```

### Rule 2: Explain Before Coding

Before writing ANY code, explain:
1. What we're creating
2. Why it's structured this way
3. How it connects to other parts

### Rule 3: Small, Testable Chunks

Break code into pieces that can be verified:

```dart
// Step 1: Create the entity (EXPLAIN AND VERIFY)
class MyEntity {
  final String name;
  MyEntity({required this.name});
}

// Step 2: Add serialization (EXPLAIN AND VERIFY)
factory MyEntity.fromJson(Map<String, dynamic> json) {
  return MyEntity(name: json['name']);
}

// Step 3: Add KML generation (EXPLAIN AND VERIFY)
String toKMLPlacemark() {
  return PlacemarkEntity.simple(...).tag;
}
```

### Rule 4: Verify Understanding

After each code block, ask:
- "Can you explain what this code does?"
- "Where would you look if this fails?"
- "How does this connect to the LG?"

## 🔧 Code Patterns

### Entity Pattern

```dart
// lib/entities/[name]_entity.dart

class MyDataEntity {
  final String id;
  final String name;
  final double lat;
  final double lng;
  
  MyDataEntity({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
  });
  
  /// Creates entity from API JSON response
  factory MyDataEntity.fromJson(Map<String, dynamic> json) {
    return MyDataEntity(
      id: json['id'],
      name: json['name'],
      lat: json['latitude'],
      lng: json['longitude'],
    );
  }
  
  /// Generates a KML placemark for this entity
  PlacemarkEntity toPlacemark() {
    return PlacemarkEntity.simple(
      id: id,
      name: name,
      lat: lat,
      lng: lng,
    );
  }
}
```

### Service Pattern

```dart
// lib/services/[name]_service.dart

import 'package:get_it/get_it.dart';

class MyDataService {
  // Dependencies via GetIt
  LGService get _lgService => GetIt.I<LGService>();
  
  // Internal state
  List<MyDataEntity> _items = [];
  List<MyDataEntity> get items => _items;
  
  /// Fetches data from source
  Future<void> fetchData() async {
    // TODO: Implement API call or data loading
    // Handle errors appropriately
  }
  
  /// Sends all items to LG as KML
  Future<void> visualizeOnLG() async {
    final placemarks = _items.map((e) => e.toPlacemark().tag).join('\n');
    final kml = KMLEntity(name: 'MyData', content: placemarks);
    await _lgService.sendKml(kml);
  }
}
```

### Screen Pattern

```dart
// lib/screens/[name]_screen.dart

class MyFeatureScreen extends StatefulWidget {
  @override
  State<MyFeatureScreen> createState() => _MyFeatureScreenState();
}

class _MyFeatureScreenState extends State<MyFeatureScreen> {
  final MyDataService _service = GetIt.I<MyDataService>();
  bool _isLoading = false;
  String? _error;
  
  @override
  void initState() {
    super.initState();
    _loadData();
  }
  
  Future<void> _loadData() async {
    setState(() { _isLoading = true; _error = null; });
    try {
      await _service.fetchData();
    } catch (e) {
      setState(() { _error = e.toString(); });
    } finally {
      setState(() { _isLoading = false; });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    if (_isLoading) return Center(child: CircularProgressIndicator());
    if (_error != null) return Center(child: Text('Error: $_error'));
    
    return ListView.builder(
      itemCount: _service.items.length,
      itemBuilder: (context, index) {
        final item = _service.items[index];
        return ListTile(
          title: Text(item.name),
          onTap: () => _flyToItem(item),
        );
      },
    );
  }
  
  Future<void> _flyToItem(MyDataEntity item) async {
    final lgService = GetIt.I<LGService>();
    await lgService.flyTo(LookAtEntity(
      lat: item.lat,
      lng: item.lng,
      range: '50000',
      tilt: '60',
      heading: '0',
    ));
  }
}
```

## 🧪 Testing Checkpoints

After each phase, verify:

### After Entities
```bash
# Verify in debug console or test file
final entity = MyDataEntity.fromJson({'id': '1', 'name': 'Test', ...});
print(entity.toPlacemark().tag);  // Should output valid KML
```

### After Services
```dart
// In home screen or test
final service = GetIt.I<MyDataService>();
await service.fetchData();
print(service.items.length);  // Should have data
```

### After Screens
- UI renders without errors
- Loading state works
- Error state works
- Actions trigger LG commands

## 🔗 Skill Chain

During execution:
- If student is confused → **lg-skeptical-mentor** for concept review
- If code has issues → Stay in exec, debug together
- After task completion → Mark task done in plan

After all tasks complete:
- → **lg-code-reviewer** (.agent/skills/lg-code-reviewer/SKILL.md)
