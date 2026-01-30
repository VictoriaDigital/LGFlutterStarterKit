---
name: Liquid Galaxy Flutter Plan Writer
description: Creates detailed implementation plans for LG Flutter features, breaking down work into clear steps.
---

# Liquid Galaxy Flutter Plan Writer 📝

Use this skill after **lg-brainstormer** when the student is ready to plan implementation. This is stage 3 in the pipeline: Init -> Brainstorm -> **Plan** -> Execute -> Review -> Quiz.

**⚠️ REMINDER**: The **Skeptical Mentor** is always active.

## 🎯 Purpose

Transform feature ideas into concrete implementation plans that:
1. Break work into manageable steps
2. Define clear acceptance criteria
3. Identify dependencies and risks
4. Estimate complexity

## 📋 Plan Structure

Create plans in `docs/plans/FEATURE-NAME-plan.md`:

```markdown
# Implementation Plan: [Feature Name]

## Overview
[Brief description from brainstorming]

## Prerequisites
- [ ] LG Starter Kit initialized
- [ ] Connection to LG verified
- [ ] Required APIs/data sources available

## Tasks

### Phase 1: Data Layer
**Estimated Time**: [X hours]

#### Task 1.1: Create Data Entity
- [ ] Define entity class in `lib/entities/`
- [ ] Add fromJson/toJson for API data
- [ ] Add toKML method if needed
- **File**: `lib/entities/[name]_entity.dart`

#### Task 1.2: Create Data Service
- [ ] Create service in `lib/services/`
- [ ] Register in GetIt (main.dart)
- [ ] Implement data fetching/caching
- **File**: `lib/services/[name]_service.dart`

### Phase 2: LG Integration
**Estimated Time**: [X hours]

#### Task 2.1: KML Generation
- [ ] Create method to generate KML from data
- [ ] Handle images/icons if needed
- [ ] Test KML output manually
- **Location**: In data service or LG service extension

#### Task 2.2: Tour Creation (if applicable)
- [ ] Define tour waypoints
- [ ] Set appropriate durations
- [ ] Add to KML generation

### Phase 3: UI Layer
**Estimated Time**: [X hours]

#### Task 3.1: Create Screen
- [ ] Create screen in `lib/screens/`
- [ ] Add to navigation
- [ ] Handle loading states
- **File**: `lib/screens/[name]_screen.dart`

#### Task 3.2: Create Widgets
- [ ] List any reusable widgets needed
- [ ] Create in `lib/widgets/`

### Phase 4: Integration
**Estimated Time**: [X hours]

#### Task 4.1: Wire Everything Together
- [ ] Connect UI to service
- [ ] Test full flow
- [ ] Handle errors gracefully

#### Task 4.2: Polish
- [ ] Add loading indicators
- [ ] Add error messages
- [ ] Test edge cases

## Acceptance Criteria
- [ ] Feature works with LG connected
- [ ] Feature fails gracefully without LG
- [ ] No analyzer warnings
- [ ] Code follows service pattern

## Risks & Mitigations
| Risk | Mitigation |
|------|------------|
| API rate limits | Add caching |
| SSH timeouts | Add retry logic |
| Large KML files | Paginate/simplify |

## Dependencies
- [List any external APIs, packages, or resources needed]
```

## 🎯 Planning Best Practices

### 1. Start with Data

Always plan the data flow first:
```
External Source → Entity → Service → KML → LG
```

### 2. Define Entities Before Services

Know your data shape before writing logic:
```dart
// Plan the entity first
class SatelliteEntity {
  final String name;
  final double lat;
  final double lng;
  final double altitude;
  
  String toKMLPlacemark() { ... }
}
```

### 3. Plan Error Handling

For each task, consider:
- What if the network fails?
- What if the LG is disconnected?
- What if the data is malformed?

### 4. Plan Test Points

Identify where manual testing is needed:
- After entity creation: verify JSON parsing
- After KML generation: verify KML is valid
- After UI: verify user flow

## 📊 Complexity Estimation

Help estimate task complexity:

| Complexity | Hours | Examples |
|------------|-------|----------|
| Simple | 0.5-1 | Add button, modify existing entity |
| Medium | 1-3 | New service, new screen |
| Complex | 3-8 | API integration, tour builder |
| Large | 8+ | Major feature with multiple services |

## 🔗 Skill Chain

After planning:
1. If plan is approved → **lg-exec** (.agent/skills/lg-exec/SKILL.md)
2. If plan needs more detail → Stay in plan-writer
3. If student doesn't understand plan → **lg-skeptical-mentor** intervention

## Plan Review Checklist

Before proceeding to execution, verify:

- [ ] Every task has a clear deliverable (file, function, etc.)
- [ ] Dependencies between tasks are clear
- [ ] Student can explain WHY each task is needed
- [ ] Error handling is considered
- [ ] Plan follows starter kit patterns (services, entities, screens)
