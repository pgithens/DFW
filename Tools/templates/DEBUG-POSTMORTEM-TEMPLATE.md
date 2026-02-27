---
type: postmortem
created: YYYY-MM-DD HH:MM
sessionId: S<YYYYMMDD>_<HHMM>
project: [project-name]
severity: [low|medium|high|critical]
tags:
  - type/postmortem
  - status/draft
---

# Debug Postmortem — [Brief Description]

**Version**: 1.0  
**Source**: Ported from Claude-Scratch `_DEBUG_POSTMORTEM_TEMPLATE.md`  
**Added**: 2026-02-27 — `feat/cs-methodology-improvements`

> **Quick Reference**: `X:\DFW\Tools\templates\FOUR-VECTOR-QUICK-REFERENCE.md`  
> **Storage**: `context/retrospectives/YYYY-MM-DD_postmortem-<slug>.md`  
> **When to create**: Any debug cycle > 15 minutes, or any error that cost significant time.  
> **When NOT required**: Minor typos, trivial misunderstandings quickly resolved.

---

**Timestamp**: YYYY-MM-DD HH:MM  
**Session ID**: S<YYYYMMDD>_<HHMM>  
**Project**: [Project Name]  
**Severity**: [Low | Medium | High | Critical]

---

## 1. Failure Description

### What Was Expected
[Clear statement of what should have happened]

### What Actually Happened
[Clear statement of what did happen]

### Impact
[Consequences of the failure — time lost, bad output, broken functionality, context disruption]

---

## 2. Four-Vector Root Cause Analysis

### Scoring Rules
- Each vector gets a percentage (0–100%)
- **Total across all four vectors MUST equal 100%**
- Be honest — especially in V3 (Agent Behavior)
- Higher score = greater contribution to the failure
- Any vector scoring > 10% MUST produce corrective actions (Section 4)

---

### V1 — Output Quality (Agent Generation)
**Score**: ___%

**Question**: Was the plan or code generation incorrect?

**Analysis**:
[Re-read the original prompt/plan and the generated output. Where did logic diverge from intent?]

**Classification**:
- [ ] Wrong algorithm
- [ ] Wrong assumptions
- [ ] Hallucinated API or method
- [ ] Missed edge case
- [ ] Stale knowledge
- [ ] Logic error
- [ ] Type mismatch
- [ ] Other: ___________

**Evidence**:
```
[Paste relevant code or plan sections that were wrong]
```

**Contributing Factors**:
-

---

### V2 — Human Input Quality
**Score**: ___%

**Question**: Was the human unclear or incomplete in their instructions?

**Analysis**:
[Examine the prompt, spec, or instructions that led to the bad output]

**Classification**:
- [ ] Ambiguous language
- [ ] Missing constraints
- [ ] Assumed context not provided
- [ ] Contradictory requirements
- [ ] Incomplete acceptance criteria
- [ ] Wrong scope / granularity
- [ ] Missing examples
- [ ] Other: ___________

**Original Prompt**:
```
[Paste the original human instruction]
```

**Improved Prompt** (what would have prevented this):
```
[Rewrite the prompt with clarity improvements]
```

**Contributing Factors**:
-

---

### V3 — Agent Behavior (Context Usage)
**Score**: ___%

**Question**: Did the agent fail to use available context properly?

> ⚠️ **CRITICAL — Be brutally honest here. Check V3 FIRST before scoring V2 or V4.**

**Analysis**:
[Did the agent have access to relevant context and fail to apply it?]

**Available Context Check**:
- [ ] `CLAUDE.md` — Does a rule cover this? Was it followed?
- [ ] `docs/DFW-CONSTITUTION.md` — Does a principle apply? Was it honored?
- [ ] `context/_ACTIVE_CONTEXT.md` — Was prior context read and applied?
- [ ] Referenced files — Were they read? Were they understood?
- [ ] Conversation history — Was prior context lost mid-conversation?
- [ ] Similar past work — Was pattern matching attempted?

**Classification**:
- [ ] Ignored existing rule
- [ ] Missed relevant context
- [ ] Didn't read referenced file
- [ ] Lost context mid-conversation
- [ ] Scope confusion (local vs global)
- [ ] Failed to ask clarifying question
- [ ] Overconfident / assumed knowledge
- [ ] Other: ___________

**Evidence**:
```
[Quote the rule / context that existed but wasn't used]
```

**Contributing Factors**:
-

---

### V4 — System / Guardrails
**Score**: ___%

**Question**: Did the system fail to provide proper guardrails?

**Analysis**:
[Should existing rules, templates, validation, or tools have caught this but didn't?]

**Classification**:
- [ ] Missing rule (should exist, doesn't)
- [ ] Rule exists but too vague
- [ ] No validation step
- [ ] No test coverage
- [ ] Handoff lost context
- [ ] Tool limitation
- [ ] Template inadequate
- [ ] No checklist for this scenario
- [ ] Other: ___________

**Gap Identified**:
```
[Describe what guardrail should exist]
```

**Contributing Factors**:
-

---

### Score Summary

| Vector | Score | Primary Contributor? |
|--------|-------|----------------------|
| V1 — Output Quality | ___% | [ ] |
| V2 — Human Input | ___% | [ ] |
| V3 — Agent Behavior | ___% | [ ] |
| V4 — System/Guardrails | ___% | [ ] |
| **Total** | **100%** | |

---

## 3. Root Cause Summary

### Primary Vector
**[V1 | V2 | V3 | V4]** at **[score]%** — [One sentence summary]

### Secondary Vector(s)
**[V1 | V2 | V3 | V4]** at **[score]%** — [One sentence summary]

### One-Line Root Cause
[If you had to explain this to someone else in one sentence, what was the core issue?]

---

## 4. Corrective Actions

### Immediate Fix (Applied Now)
- [ ] [Action taken to resolve this specific instance]

### V1 Actions — Output Improvement
**Required if V1 score > 10%**:
- [ ] Flag pattern for extraction: "[Agent tends to do X when Y]"
- [ ] Add to `CLAUDE.md` as anti-pattern warning
- [ ] Create validation checklist for this type of output

### V2 Actions — Prompt / Spec Improvement
**Required if V2 score > 10%**:
- [ ] Add to prompt template: "[Specific requirement to always include]"
- [ ] Create checklist for this type of request
- [ ] Update `docs/PROJECT_OVERVIEW.md` with clearer constraint

### V3 Actions — Agent Behavior Fix
**Required if V3 score > 10%**:
- [ ] `CLAUDE.md` addition: "[New rule or clarification]"
- [ ] Context-loading reminder: "[What to check before acting]"
- [ ] Add to `context/_ACTIVE_CONTEXT.md`: "[Key constraint to carry forward]"

### V4 Actions — System / Guardrail Enhancement
**Required if V4 score > 10%**:
- [ ] New rule: "[Specific guardrail to add to `DFW-CONSTITUTION.md` or `CLAUDE.md`]"
- [ ] New validation step: "[Check to perform before proceeding]"
- [ ] Template amendment: "[What to add and to which template]"
- [ ] Tag as `#source/dfw-feedback #route/dfw` if methodology-level

---

## 5. Feed Forward

### Patterns to Extract (→ Skills Library)
- [Any reusable pattern discovered during debugging]

### Cross-Project Applicability
- [ ] This issue could occur in other projects
- [ ] Recommend promoting solution to global scope

### Constitution / CLAUDE.md Amendments Proposed
- [ ] [Global Constitution change needed]
- [ ] [Project CLAUDE.md change needed]

---

## 6. Validation

### How We'll Know This Is Fixed
[Specific test case or scenario that would fail before but pass after corrections]

### Monitoring
[What to watch for in future sessions to confirm non-recurrence]

---

## 7. Session Impact

**Time Lost**: [Estimate of time spent debugging]  
**Context Disruption**: [Minimal | Moderate | Significant | Session-Derailing]  
**Learning Value**: [Low | Medium | High — was this worth it despite the cost?]

---

## 8. Honest Reflection

### Agent Self-Assessment
[Honest, non-defensive reflection on the agent's role in the failure.
This section is blameless — its purpose is improvement, not accountability theater.]

### Collaboration Note
[What does this reveal about how human and AI are working together?
What should we adjust going forward?]

---

**Postmortem Status**: [Draft | Corrective Actions Applied | Closed]  
**Follow-Up Required**: [Yes / No — if Yes, link to TODO item]

---

## Appendix: Supporting Evidence

### Relevant Code / Output
```
[Paste full context if needed]
```

### Conversation Excerpts
```
[Paste relevant conversation sections]
```

### File States
```
[Before/after comparisons if applicable]
```

---

## Related Documents

- `X:\DFW\Tools\templates\FOUR-VECTOR-QUICK-REFERENCE.md` — quick scoring reference
- `X:\DFW\Tools\templates\schemas\corrective-actions.schema.json` — JSON schema for structured output
- `X:\DFW\Tools\templates\schemas\retro-signals.schema.json` — JSON schema for retrospective signals
- `docs/DFW-CONSTITUTION.md` — "Failure Retrospective" rule, P6 (Feedback Closes the Loop)
- `X:\DFW\Tools\templates\DFW-DOCTOR-CHECKLIST.md` — CHECK 3 (Governance Health) references this template
- `plans/_TODO.md` — corrective actions land here with `#source/dfw-feedback #route/dfw`

---

**Status**: Active  
**Maintained by**: DFW methodology team  
**Ported from**: Claude-Scratch `_DEBUG_POSTMORTEM_TEMPLATE.md`  
**Amendment history**: v1.0 — initial port, 2026-02-27
