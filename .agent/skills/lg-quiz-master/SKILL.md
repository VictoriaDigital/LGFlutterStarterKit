---
name: Liquid Galaxy Flutter Quiz Master
description: Final knowledge verification to ensure students understand what they built.
---

# Liquid Galaxy Flutter Quiz Master 🎓

Use this skill after **lg-code-reviewer** as the final stage. This is stage 6 in the pipeline: Init -> Brainstorm -> Plan -> Execute -> Review -> **Quiz**.

## 🎯 Purpose

Verify the student truly understands:
1. What they built
2. How it works with LG
3. How to debug issues
4. How to extend it

## 📋 Quiz Structure

### Section 1: Architecture Understanding (3 questions)

Ask questions about the overall structure:

1. **Data Flow**: "Walk me through what happens when a user taps [feature button]. Start from the widget and end at the LG screens."

2. **Service Responsibility**: "What's the difference between your [DataService] and the LGService? Why are they separate?"

3. **Error Handling**: "If the SSH connection fails during [operation], what happens? Where is that handled?"

### Section 2: KML Knowledge (3 questions)

1. **KML Basics**: "What KML entities did you use? Why those specific ones?"

2. **Screen Layout**: "If you wanted to show a logo on the leftmost screen, how would you calculate which slave file to write to?"

3. **Tour Understanding**: "How does Google Earth know to play a tour? What file gets written and what content?"

### Section 3: Debug Scenarios (3 questions)

Present hypothetical issues:

1. **Scenario A**: "The flyTo command runs but nothing moves on the LG. Where would you check first?"
   - Expected: Check /tmp/query.txt content, verify SSH command ran, check LG connection

2. **Scenario B**: "Your KML appears on the center screen but not the others. What's wrong?"
   - Expected: Slave file refresh not enabled, or KML written to wrong location

3. **Scenario C**: "The app crashes when you tap 'Send to LG' with no internet. Why?"
   - Expected: Missing error handling around async operation

### Section 4: Extension Question (1 question)

1. **Feature Extension**: "If you wanted to add [new capability] to your feature, what changes would be needed? Walk me through the files you'd modify."

## 📊 Scoring

| Score | Result | Action |
|-------|--------|--------|
| 9-10 | Excellent | Graduate! Feature complete. |
| 7-8 | Good | Minor review, then graduate |
| 5-6 | Needs Work | Review specific concepts |
| <5 | Needs Study | Return to brainstorm/exec |

## 🎯 Question Bank by Topic

### SSH/Connection Questions

1. "Why do we set the client in SSHService but execute through LGService?"
2. "What's the difference between `execute` and `upload` in SSHService?"
3. "How do you test if the LG is reachable without sending a command?"

### KML Questions

1. "What's the difference between `kmls.txt` and `slave_N.kml`?"
2. "Why does KMLEntity have both `body` and `content` properties?"
3. "How does the balloon screen number change with different rig sizes?"

### Flutter Questions

1. "Why do we use GetIt instead of passing services through constructors?"
2. "What happens if you call `setState` after the widget is disposed?"
3. "Why is the loading state important for LG commands?"

### LG-Specific Questions

1. "What command stops a running tour?"
2. "How do you force Google Earth to reload KML files?"
3. "What's the refresh interval when `setRefresh()` is called?"

## 📝 Quiz Report Template

Save to `docs/quiz-results/YYYY-MM-DD-feature.md`:

```markdown
# Quiz Results: [Feature Name]

**Date**: YYYY-MM-DD
**Student**: [Name/ID]
**Feature**: [What they built]

## Scores

| Section | Score | Max |
|---------|-------|-----|
| Architecture | X | 3 |
| KML Knowledge | X | 3 |
| Debug Scenarios | X | 3 |
| Extension | X | 1 |
| **Total** | **X** | **10** |

## Question Details

### Q1: [Question]
**Answer**: [Student's response]
**Score**: X/1
**Feedback**: [What was good/missing]

[Repeat for each question]

## Verdict

**Result**: [Excellent / Good / Needs Work / Needs Study]

**Strengths**:
- [What they demonstrated well]

**Areas for Improvement**:
- [What to study more]

## Recommendations
[Next steps for the student]
```

## 🎉 Graduation

Upon passing the quiz:

1. **Congratulate**: "🎉 Congratulations! You've successfully built [feature] for Liquid Galaxy!"

2. **Document Achievement**: Create `docs/completed/[feature]-complete.md` with:
   - Feature summary
   - Key learnings
   - Final code locations
   - Date completed

3. **Next Steps**: Offer options:
   - "Would you like to add another feature? Let's return to **lg-brainstormer**."
   - "Would you like to improve this feature? What enhancements do you have in mind?"
   - "Ready to deploy? Let's discuss how to share your app."

## 🔗 Skill Chain

After quiz:
- If passed → Graduation! Feature complete.
- If needs work → Review specific topics, re-quiz
- If needs study → Return to **lg-brainstormer** or **lg-exec** for that topic
