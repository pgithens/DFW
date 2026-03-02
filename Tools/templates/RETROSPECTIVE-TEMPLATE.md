# DFW Retrospective Template

**Version**: 1.0  
**Added**: 2026-03-01 — `feat/cs-methodology-improvements` (CS-9)

> **What is a retrospective?**
> A retrospective is how the flywheel turns. It is the structured close-of-session
> reflection that converts session experience into methodology improvement. Without it,
> friction stays friction. With it, friction becomes a rule, a skill, or a guardrail.
>
> **When to create one:** At the end of any session with meaningful work. The DFW
> Operating Manual Section 8 Step 16 makes this mandatory. This template is how you do it.
>
> **Relationship to retro-signals schema:** This template produces a human-readable
> Markdown artifact. For structured signal extraction and flywheel automation, also
> populate `Tools/templates/schemas/retro-signals.schema.json`. The two are complementary —
> the Markdown is the narrative; the schema is the signal.
>
> **Storage:** `context/NNN-retro-<slug>.md`  
> **Naming:** Follows `NNN-type-slug.md` convention. Sequence within `context/`.

---

## Usage

Copy the template block below. Fill in all mandatory sections. Optional sections are
marked — remove them if they genuinely do not apply, but err on the side of including them.

Complete the three-question framework (Section 1) before anything else. The structure
follows Operating Manual Section 8, Step 16 exactly.

---

## Template

```markdown
---
type: retro
created: YYYY-MM-DDT00:00:00
sessionId: S<YYYYMMDD>_<HHMM>
project: <project-name>
branch: <active-branch-or-n/a>
source: <claude-desktop | cursor | claude-code>
tags: [#status/done, #source/review]
---

# Retrospective — [Session Description]

**Session**: S<YYYYMMDD>_<HHMM>  
**Date**: YYYY-MM-DD  
**Project**: [Project Name]  
**Branch**: [Active branch or N/A]  
**Duration**: [Approximate minutes]

---

## 1. Three-Question Framework

> Answer these in order. Do not skip ahead. The root cause question (C) is only
> answerable after you have completed A and B honestly.

### A. What Worked?

List approaches, decisions, or patterns that were effective. Be specific enough
that you could repeat the pattern intentionally in a future session.

- 
- 
- 

### B. What Didn't Work?

List problems, inefficiencies, or mistakes. Vague answers ("it was slow") produce
vague actions. Name the specific decision, tool, or step that failed.

- 
- 
- 

### C. Why? (Root Cause)

For each item in B, ask why at least three times before accepting an answer.
Categorize each root cause using the taxonomy below.

| Problem (from B) | Root Cause | Category |
|-----------------|------------|----------|
| [Problem 1] | [Why it happened — 3× why applied] | Systemic / Individual / External |
| [Problem 2] | [Why it happened] | Systemic / Individual / External |

**Root Cause Categories:**
- **Systemic** — a process, rule, tool, or architecture needs to change
- **Individual** — a specific mistake or knowledge gap (yours or the agent's)
- **External** — a dependency or constraint outside your control

---

## 2. Insight-to-Action Table

Every root cause from Section 1C MUST produce at least one action. No unresolved root causes.

| Root Cause | Type | Action | Where It Goes |
|------------|------|--------|---------------|
| [Root cause 1] | Systemic — process | [Specific action] | Operating Manual / CLAUDE.md |
| [Root cause 2] | Systemic — tooling | [Specific action] | Personal config / scripts |
| [Root cause 3] | Individual — knowledge | [Specific action] | CLAUDE.md |
| [Root cause 4] | External | [Mitigation documented] | Project docs / _TODO.md |

**Action routing guide:**

| Root Cause Type | Default Action | Where |
|----------------|----------------|-------|
| Systemic — process | Update workflow or add rule | Operating Manual, `CLAUDE.md` |
| Systemic — tooling | Improve or replace tool | Personal config, scripts |
| Systemic — architecture | Refactor or redesign | ADR, `plans/_TODO.md` |
| Individual — knowledge gap | Document the lesson | `CLAUDE.md` |
| Individual — mistake | Add guardrail | `CLAUDE.md`, checklist |
| External — dependency | Document mitigation | Project docs, `plans/_TODO.md` |

---

## 3. Patterns and Signals

### Rule Candidates
> Potential rules for `CLAUDE.md` (local) or `DFW-CONSTITUTION.md` (global).
> Use the local-first validation model — propose global only after local validation.

| Proposed Rule | Scope | Trigger | Rationale |
|--------------|-------|---------|-----------|
| [Rule text in imperative form] | local / global | [Scenario that motivated it] | [Why this prevents recurrence] |

*If none: leave table empty — do not force a rule candidate if one didn't emerge.*

### Reusable Patterns (Skills Candidates)
> Patterns good enough to extract into the Skills Library for reuse across projects.

- **[Pattern name]**: [What it is, when to use it, why it works]

*If none: omit this section.*

### Anti-Patterns
> What not to do. Name it, explain why it failed, and describe the better approach.

| What | Why It Failed | Better Approach | Warning Signs |
|------|--------------|-----------------|---------------|
| [Anti-pattern] | [Root cause] | [Correct approach] | [How to spot it early] |

*If none: omit this section.*

---

## 4. Session Artifacts

### Completed This Session
- [x] [Task or item completed — reference `plans/_TODO.md` entry]
- [x] [Task or item completed]

### Created This Session

| File | Purpose |
|------|---------|
| `path/to/file.md` | [What it is] |

### Modified This Session

| File | Change |
|------|--------|
| `path/to/file.md` | [What changed and why] |

---

## 5. Next Session Prep

### Priority Items
1. [First priority for next session]
2. [Second priority]
3. [Third priority]

### Open Questions
- [Question 1] — tag `#source/ambiguity #route/dfw` if a methodology gap
- [Question 2]

### Context to Preserve
> Key facts, decisions, or state that MUST carry into the next session's
> `context/_ACTIVE_CONTEXT.md`. If it's not here and not in active context, it's gone.

- [Critical context item 1]
- [Critical context item 2]

---

## 6. Flywheel Routing

> Check all that apply. Each checked item requires a follow-on action.

- [ ] **Methodology friction found** → tag `#source/dfw-feedback #route/dfw`, add to DFW project backlog
- [ ] **Ambiguity triggered** → already routed via `#source/ambiguity #route/dfw` (Step 11)
- [ ] **Rule candidate surfaced** → added to Section 3 above, queued for CLAUDE.md amendment
- [ ] **Skill candidate surfaced** → added to Section 3 above, queued for Skills Library
- [ ] **Postmortem created** → reference file path: `context/retrospectives/NNN-postmortem-*.md`
- [ ] **Cross-project pattern** → note which projects benefit, route to global scope

---

## 7. DFW Doctor Quick Check
> Run after completing the retrospective. Record PASS / WARN / BLOCK for each.

| Check | Status | Notes |
|-------|--------|-------|
| Project Health — core artifacts present and current | | |
| Session Health — active context updated; git action recorded | | |
| Governance Health — rules followed; no unauthorized overrides | | |
| Retrospective Health — all three questions answered; actions assigned | | |

**Overall**: PASS / WARN / BLOCK  
**Deferred items** (WARN/BLOCK that were not resolved this session):
```

---

## Relationship to retro-signals Schema

This Markdown template and `Tools/templates/schemas/retro-signals.schema.json` are
paired artifacts. They cover the same session content from two different angles:

| This Template | retro-signals Schema |
|---------------|---------------------|
| Human-readable narrative | Machine-readable structured signals |
| Created by the agent/author during session close | Populated for automated pattern extraction |
| Lives in `context/NNN-retro-*.md` | Lives alongside the retro or in a signals pipeline |
| Mandatory — required by Operating Manual Step 16 | Recommended — used when flywheel automation is active |

When both exist for the same session, the schema `session_id` MUST match this file's
`sessionId` frontmatter field. Do not create the schema without the Markdown — the
narrative is the primary artifact.

---

## Validation Checklist

Before considering a retrospective complete, confirm:

- [ ] All three framework questions answered (A, B, C) — C has root cause categories assigned
- [ ] Every root cause in Section 1C has at least one action in Section 2
- [ ] Rule candidates documented if any surfaced (empty table is fine if none)
- [ ] Session artifacts table reflects reality — no omissions
- [ ] Next session priorities listed
- [ ] Flywheel routing section reviewed and checked
- [ ] DFW Doctor quick check completed
- [ ] Active context updated to reflect session close state

---

## Related Documents

- `docs/DFW-CONSTITUTION.md` — P6 (Feedback Closes the Loop), P1 (Context Is Currency)
- `docs/DFW-OPERATING-MANUAL.md` — Section 8 Step 16 (Session Retrospective)
- `Tools/templates/schemas/retro-signals.schema.json` — machine-readable signal extraction
- `Tools/templates/HANDOFF-TEMPLATE.md` — companion artifact for session close
- `Tools/templates/DFW-DOCTOR-CHECKLIST.md` — Section 7 source (Doctor quick check)
- `context/_ACTIVE_CONTEXT.md` — receives Section 5 (next session prep) content
- `context/_DECISIONS_LOG.md` — receives significant decisions from Section 3

---

---

## Registration

When this file is created or updated, the following must also be updated:

- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Step 5 copy table (source: `Tools/templates/RETROSPECTIVE-TEMPLATE.md`, destination: `<project>/context/retrospectives/_RETRO-TEMPLATE.md`)
- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Section 8 Step 16 reference (confirm step still points to this template)
- [ ] Any project already scaffolded before this template existed (manual copy required)

---

**Status**: Active  
**Maintained by**: DFW methodology team  
**Amendment history**: v1.0 — initial creation, 2026-03-01 (CS-9). Registration section backfilled 2026-03-01 (LOCAL RULE v0.10.0).
