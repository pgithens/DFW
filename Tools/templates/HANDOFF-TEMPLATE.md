# DFW Handoff Template

**Version**: 1.0  
**Source**: Ported from Claude-Scratch `_HANDOFF_TEMPLATE.md` v1.1 (R17 fields included)  
**Added**: 2026-02-27 — `feat/cs-methodology-improvements`

> **What is a handoff?**
> A handoff is how context survives tool boundaries and session gaps. Every tool
> transition and every session boundary requires one. The handoff is the single
> artifact that lets the next tool — or next session — pick up exactly where you
> left off without asking any questions.
>
> **Reusable Architectural State:** A well-written handoff is not a disposable note.
> It is persistent context that compounds. The full handoff stack for a project is the
> story an agent reads to get up to speed with zero clarifying questions. This is how
> Claude Code can execute autonomously: it reads the handoff stack and knows everything
> the author knew.
>
> **Storage:** `prompts/handoffs/YYYY-MM-DD_<slug>-handoff.md`  
> **Naming:** Follow `NNN-type-slug.md` convention if sequencing within `prompts/`.

---

## Usage

Copy the template block below, fill in all sections, and save to `prompts/handoffs/`.
Delete any section that genuinely does not apply — but err on the side of leaving it in.

Refer to **Handoff Types** below to pick the right level of detail for your transition.

---

## Template

```markdown
---
type: handoff
from: <source-tool-or-session>
to: <destination-tool-or-session>
created: YYYY-MM-DD
sessionId: S<YYYYMMDD>_<HHMM>
project: <project-name>
issueState: <CONTINUING | DECOMPOSED | COMPLETE → PR #N | N/A — tool transition>
authorAvailable: <Yes | Limited (hours/timezone) | No>
tags: [#status/active, #priority/normal]
---

# Handoff: [Brief Description]

**From**: [Source Tool / Session]  
**To**: [Destination Tool / Session]  
**Date**: YYYY-MM-DD  
**Session**: S<YYYYMMDD>_<HHMM>  
**Project**: [Project Name]  
**Issue State**: [CONTINUING | DECOMPOSED | COMPLETE → PR #N | N/A — tool transition]  
**Author Available**: [Yes | Limited (hours/timezone) | No]

---

## Context

### What Was Done
- [Describe completed work]
- [Key accomplishments]
- [Current system state]

### Decisions Made
- [Decision 1 — with rationale, not just what was chosen]
- [Decision 2 — with rationale]

### Current State
- [Where are we right now?]
- [What is the state of the system, codebase, or artifact?]

---

## Intent

### What Needs to Happen Next
- [Primary objective]
- [Secondary objectives]

### Why This Matters
- [Business or technical rationale]
- [What depends on this work]

### Success Criteria
- [ ] [Criterion 1 — measurable]
- [ ] [Criterion 2 — measurable]
- [ ] [Criterion 3 — measurable]

---

## Constraints

### What Must Not Change
- [Immutable aspects — interfaces, contracts, data schemas]
- [Protected areas]

### Boundaries and Limitations
- [Scope boundaries]
- [Technical constraints]
- [Time constraints]

### Dependencies
- [What this work depends on]
- [What depends on this work]

---

## Files and Artifacts

### Files Involved
- `path/to/file1.ext` — [Purpose]
- `path/to/file2.ext` — [Purpose]

### Artifacts Created This Session
- [Document 1]
- [Code artifact 2]

### References
- [Link to related docs]
- [Link to decisions log]
- [Link to active context]

---

## Open Questions

### Unresolved Issues
1. [Question 1] — tag with `#source/ambiguity #route/dfw` if it represents a methodology gap
2. [Question 2]

### Needs Clarification
- [Item requiring human decision]
- [Item requiring further research]

### Next Phase Should Address
- [Topic for next phase]
- [Investigation needed]

---

## Notes

[Any additional context, warnings, or information that doesn't fit the sections above.
Include environment-specific setup steps here if the recipient may have a different
environment than the author.]
```

---

## Handoff Types

Choose the right depth for your transition. All types use the same template — the
difference is which sections you fill in with the most care.

### Type 1 — Tool Transition
Moving from one tool to another within the same session (e.g., Claude Desktop → Cursor).

**Critical sections**: Context, Intent, Files, Constraints  
**Issue State**: `N/A — tool transition`  
**Author Available**: `Yes` (you're still there)

### Type 2 — Session End
Created at the end of a working session for the next session to pick up.

**Critical sections**: Context (What Was Done), Intent (What's Next), Open Questions  
**Issue State**: `CONTINUING` (if more work needed) or `COMPLETE → PR #N`  
**Author Available**: `Limited` or `No` (you may not be around tomorrow)

### Type 3 — Phase Transition
Moving between major development phases (e.g., Research → Implementation).

**Critical sections**: All sections, especially Success Criteria  
**Issue State**: `COMPLETE → PR #N` (prior phase) or `CONTINUING` (same branch)  
**Author Available**: As applicable

### Type 4 — Cross-Developer / Collaboration
Passing work to a different developer or team member.

**Critical sections**: All sections. Environment Setup in Notes is essential.  
**Required fields**: `Issue State` and `Author Available` are not optional here.  
**Author Available**: Be precise — include timezone and availability window if Limited.

---

## Issue State Field Guide

| Value | When to Use |
|-------|-------------|
| `CONTINUING` | Work is paused — same branch, more work needed next session |
| `DECOMPOSED` | This issue was broken into child issues — list them in Open Questions |
| `COMPLETE → PR #N` | Work is done and a PR has been opened; link to it |
| `N/A — tool transition` | This is a within-session tool switch, not a branch-level state |

---

## Author Available Field Guide

| Value | When to Use |
|-------|-------------|
| `Yes` | You will be available to answer questions from the recipient |
| `Limited (hours/timezone)` | You are reachable but with constraints — specify them in Notes |
| `No` | You are not available — the handoff must be self-contained |

When `No`: the handoff MUST be complete enough that the recipient can proceed without
contacting you. Every open question must be documented. Environment setup must be in Notes.

---

## Validation Checklist

Before considering a handoff complete, confirm:

- [ ] All six standard sections present (Context, Intent, Constraints, Files, Open Questions, Notes)
- [ ] `Issue State` field filled
- [ ] `Author Available` field filled
- [ ] Session ID is consistent with other artifacts created today
- [ ] File paths are absolute or clearly relative to project root
- [ ] Success criteria are measurable (not "looks good" — testable)
- [ ] Open questions explicitly listed — none buried in prose
- [ ] Recipient knows what to do next without asking

---

## Best Practices

**DO:**
- Create a handoff for every tool transition, even short ones
- Be specific about file paths and locations
- Include session IDs for traceability back to `context/_DECISIONS_LOG.md`
- List open questions explicitly — they become `#source/ambiguity` items
- Define clear, measurable success criteria
- Include environment setup in Notes when the recipient may have a different setup

**DON'T:**
- Assume the recipient has your context — write as if they don't
- Skip handoffs for "quick" transitions — quick transitions become context loss
- Use vague descriptions ("fix the bug", "continue the work")
- Leave questions buried in paragraphs where they won't be found
- Omit the rationale for decisions — "what" without "why" forces guessing

---

## Integration with DFW Session Lifecycle

Per the DFW Operating Manual Section 8 (Session Lifecycle):

- **CLOSE Step 18**: "If tool transition needed: write a handoff to `prompts/handoffs/`"
- **START Step 5**: "Read `context/_ACTIVE_CONTEXT.md`" — the active context and the latest handoff together form the full picture

The handoff carries the **transition story**. The active context carries the **current state**.
Both are required. Neither replaces the other.

---

## Related Documents

- `docs/DFW-CONSTITUTION.md` — P1 (Context Is Currency), P4 (Explicit Over Implicit)
- `docs/DFW-OPERATING-MANUAL.md` — Section 6 (Handoff Protocol), Section 8 (Session Lifecycle)
- `context/_ACTIVE_CONTEXT.md` — current project state (complements the handoff)
- `context/_DECISIONS_LOG.md` — decisions referenced in handoff rationale

---

**Status**: Active  
**Maintained by**: DFW methodology team  
**Ported from**: Claude-Scratch `_HANDOFF_TEMPLATE.md` v1.1 (R17: Issue State + Author Available)  
**Amendment history**: v1.0 — initial port, 2026-02-27
