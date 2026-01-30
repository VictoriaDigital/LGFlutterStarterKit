---
name: Liquid Galaxy Flutter Code Reviewer
description: Reviews implemented features for code quality, LG best practices, and Flutter patterns.
---

# Liquid Galaxy Flutter Code Reviewer 🔍

Use this skill after **lg-exec** when implementation is complete. This is stage 5 in the pipeline: Init -> Brainstorm -> Plan -> Execute -> **Review** -> Quiz.

## 🎯 Purpose

Ensure code quality by checking:
1. LG-specific best practices
2. Flutter/Dart patterns
3. Error handling
4. Code organization

## 📋 Review Checklist

### 1. Service Layer Review

```markdown
#### SSH/LG Integration
- [ ] All LG commands go through LGService
- [ ] SSH errors are caught and handled
- [ ] Connection state is checked before commands
- [ ] No hardcoded credentials

#### Service Pattern
- [ ] Services are registered in GetIt
- [ ] Services don't directly reference widgets
- [ ] State is properly managed
- [ ] Async operations use try/catch
```

### 2. Entity Review

```markdown
#### Data Entities
- [ ] fromJson handles missing/null values
- [ ] toMap/toJson for persistence
- [ ] Immutable where possible (final fields)

#### KML Entities
- [ ] Uses starter kit entities, not custom strings
- [ ] KML output is valid XML
- [ ] Special characters are escaped
- [ ] Coordinates are in correct order (lng,lat,alt)
```

### 3. UI Review

```markdown
#### State Management
- [ ] Loading states shown during async ops
- [ ] Error states displayed to user
- [ ] No setState after dispose
- [ ] Proper widget disposal (controllers, etc.)

#### UX
- [ ] Connection status visible
- [ ] Feedback for LG commands (snackbars, etc.)
- [ ] Disabled states for offline mode
- [ ] No UI freezing during operations
```

### 4. Error Handling Review

```markdown
#### Network Errors
- [ ] API failures show user-friendly messages
- [ ] Retry logic where appropriate
- [ ] Timeout handling

#### LG Errors  
- [ ] SSH connection failures handled
- [ ] KML send failures handled
- [ ] User notified of LG issues
```

## 🔴 Common Issues to Flag

### Issue: Raw KML Strings

```dart
// ❌ Bad: Hardcoded KML
final kml = '''
<?xml version="1.0"?>
<kml><Document>...
''';

// ✅ Good: Use entities
final placemark = PlacemarkEntity.simple(...);
final kml = KMLEntity(name: 'My', content: placemark.tag);
```

### Issue: Direct SSH Calls

```dart
// ❌ Bad: Bypassing LGService
await sshService.execute('echo "flytoview=..." > /tmp/query.txt');

// ✅ Good: Use LGService
await lgService.flyTo(lookAt);
```

### Issue: Unhandled Async

```dart
// ❌ Bad: No error handling
void _loadData() {
  service.fetchData();  // Fire and forget
}

// ✅ Good: Proper async handling
Future<void> _loadData() async {
  try {
    await service.fetchData();
  } catch (e) {
    // Handle error
  }
}
```

### Issue: Memory Leaks

```dart
// ❌ Bad: No disposal
class _MyState extends State<MyWidget> {
  final controller = TextEditingController();
  // Missing dispose!
}

// ✅ Good: Proper disposal
@override
void dispose() {
  controller.dispose();
  super.dispose();
}
```

## 📊 Review Report Template

Create review report in `docs/reviews/YYYY-MM-DD-feature.md`:

```markdown
# Code Review: [Feature Name]

**Date**: YYYY-MM-DD
**Reviewer**: AI Mentor
**Status**: [Approved / Needs Changes]

## Summary
[Brief overview of what was implemented]

## Strengths
- [Good practice observed]
- [Another good practice]

## Issues Found

### Issue 1: [Title]
**Severity**: [Critical / Major / Minor]
**Location**: `lib/services/my_service.dart:45`
**Problem**: [Description]
**Suggestion**: [How to fix]

### Issue 2: [Title]
...

## Recommendations
1. [Suggestion for improvement]
2. [Another suggestion]

## Checklist Results
- [x] Service layer: Passed
- [x] Entities: Passed
- [ ] UI: 1 issue found
- [x] Error handling: Passed

## Verdict
[Final assessment and whether to proceed to Quiz stage]
```

## 🔗 Skill Chain

After review:
- If critical issues → Return to **lg-exec** to fix
- If minor issues → Note them, proceed to **lg-quiz-master**
- If all good → **lg-quiz-master** (.agent/skills/lg-quiz-master/SKILL.md)
