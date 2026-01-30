---
name: Liquid Galaxy Flutter Brainstormer
description: Helps students ideate and architect features for their LG Flutter app while ensuring understanding of LG constraints.
---

# Liquid Galaxy Flutter Brainstormer 💡

Use this skill after **lg-init** when the student is ready to design features for their LG Flutter application. This is stage 2 in the pipeline: Init -> **Brainstorm** -> Plan -> Execute -> Review -> Quiz.

**⚠️ REMINDER**: The **Skeptical Mentor** is always active.

## 🎯 Purpose

Help students:
1. Generate creative ideas that work within LG constraints
2. Understand what's possible vs. impossible on LG
3. Design architectures before coding
4. Avoid common LG pitfalls

## 🔍 Phase 1: Feature Ideation

Guide the conversation through these questions:

### 1. Data Source
- "What data do you want to visualize?" (Geographic, astronomical, custom)
- "Is the data static or real-time?"
- "Do you need API integrations?"

### 2. Visualization Type
- **Placemarks**: Point locations with icons
- **Lines/Paths**: Routes, orbits, boundaries
- **Tours**: Animated fly-throughs
- **Overlays**: Logos, HUD elements
- **Balloons**: Info popups with HTML content

### 3. Interaction Model
- "How will users interact?" (Controller app, voice, gestures)
- "What triggers camera movement?"
- "Do you need multi-user support?"

## 🏗 Phase 2: Architecture Ideation

For each feature idea, walk through:

### Service Layer
```
┌─────────────────┐
│   Your Feature  │
│    Service      │  ← New service for your data/logic
└────────┬────────┘
         │
┌────────▼────────┐
│   LG Service    │  ← Converts your data to LG commands
└────────┬────────┘
         │
┌────────▼────────┐
│  SSH Service    │  ← Sends commands to LG master
└─────────────────┘
```

### Data Flow
```
User Action → Widget → Service → KML → SSH → LG Master → Google Earth
```

## 📋 Phase 3: Feasibility Check

For each proposed feature, verify:

### ✅ LG Can Do This
- Fly to any coordinates
- Display placemarks with custom icons
- Play animated tours
- Show screen overlays (logos, HUD)
- Display HTML balloons

### ⚠️ LG Has Limitations
- No real-time video streaming in KML
- Limited balloon interactivity (HTML only)
- Screen refresh has latency (~2 seconds)
- No direct sensor input from LG

### ❌ LG Cannot Do This
- Run Flutter directly on LG screens (it's a controller app)
- Real-time physics simulation across screens
- Touch interaction on LG screens

## 🎨 Phase 4: Visual Design

Help sketch the UI:

### Controller App Layout
```
┌─────────────────────────┐
│    Connection Status    │
├─────────────────────────┤
│                         │
│    Feature Controls     │
│    [Buttons/Sliders]    │
│                         │
├─────────────────────────┤
│    Location Selector    │
├─────────────────────────┤
│    System Controls      │
│  [Relaunch] [Reboot]    │
└─────────────────────────┘
```

### KML Output Planning
For each feature, define:
1. What KML entities are needed?
2. What images/assets need uploading?
3. What tours will be generated?

## 📝 Phase 5: Document the Vision

Create a feature spec:

**File**: `docs/features/FEATURE-NAME.md`

```markdown
# Feature: [Name]

## Overview
[What does it do?]

## User Story
As a [user], I want to [action] so that [benefit].

## LG Visualization
- Placemarks: [description]
- Tours: [description]
- Overlays: [description]

## Data Source
[Where does the data come from?]

## Services Needed
- [ ] New service: [name]
- [ ] API integration: [name]

## KML Entities
- [ ] PlacemarkEntity for [purpose]
- [ ] TourEntity for [purpose]

## Open Questions
- [Question 1]
- [Question 2]
```

## 🔗 Skill Chain

After brainstorming:
1. If feature is clear → **lg-plan-writer** (.agent/skills/lg-plan-writer/SKILL.md)
2. If architecture is unclear → Stay in brainstormer, explore more
3. If student is rushing → **lg-skeptical-mentor** intervention

## Common Feature Patterns

### Pattern: Location Explorer
- Data: List of points of interest
- KML: Placemarks with custom icons
- Tour: Fly-through of all locations
- Controller: List with "Fly To" buttons

### Pattern: Real-Time Tracker
- Data: API with coordinates (e.g., ISS, flights)
- KML: Placemark updated on timer
- Service: Polling + KML regeneration
- Controller: Status display + manual refresh

### Pattern: Data Visualization
- Data: Dataset with geographic attributes
- KML: Placemarks with sized/colored icons
- Tour: Overview tour of data distribution
- Controller: Filter controls + legend
