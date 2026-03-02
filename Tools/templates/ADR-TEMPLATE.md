# DFW ADR Template — Architecture Decision Record

**Version**: 1.0  
**Added**: 2026-03-01 — `feat/cs-methodology-improvements` (CS-11)

> **What is an ADR?**
> An Architecture Decision Record captures a significant decision: what was decided,
> why, what alternatives were considered, and what the consequences are. It is the
> answer to "why does the codebase/methodology look like this?" six months from now.
>
> **When to create one:** When a decision is significant, hard to reverse, or likely
> to be questioned later. If you find yourself explaining the same decision twice,
> it needed an ADR.
>
> **Relationship to _DECISIONS_LOG.md:** The decisions log is a running chronological
> record — fast to write, low ceremony. ADRs are formal, numbered artifacts for
> decisions with lasting architectural impact. When in doubt, start with the log.
> Promote to an ADR when the decision warrants permanence and structure.
>
> **Storage:** `docs/ADR/NNN-adr-<slug>.md`  
> **Naming:** Follows `NNN-type-slug.md` convention. Sequence within `docs/ADR/`.  
> **Example:** `docs/ADR/001-adr-use-uv-for-python-packages.md`

---

## Usage

Copy the template block below. Fill in all mandatory sections. Sections marked
optional may be omitted if they genuinely do not apply — but include them when
the decision involved real trade-offs between alternatives.

The `Status` field follows a defined lifecycle — see the Status Lifecycle section below.

---

## Template

---
type: adr
number: NNN
created: YYYY-MM-DDT00:00:00
updated: YYYY-MM-DD
sessionId: S-YYYYMMDD-HHMM
project: project-name
status: proposed
tags: [status/active, priority/normal]
---

# ADR-NNN — Title

**Number**: ADR-NNN  
**Date**: YYYY-MM-DD  
**Status**: Proposed | Accepted | Deprecated | Superseded by ADR-NNN  
**Project**: [Project Name]  
**Session**: S-YYYYMMDD-HHMM  
**Deciders**: [Who made this decision — human, agent, or both]

---

## Context

> What is the situation that requires a decision? What forces are at play?
> What constraints exist? Be specific — vague context produces vague decisions.

[Describe the situation, the problem, the constraints, and why a decision is needed now.]

---

## Decision

> State the decision clearly and directly. One paragraph maximum.
> Lead with the conclusion — do not bury it.

[We will / We have decided to / The approach is: ...]

---

## Options Considered

> List the alternatives that were seriously evaluated. Include the option chosen.
> At least two options — if only one was considered, document why.

### Option A — [Name] (chosen)

[Description of the option.]

**Pros:**
- [Pro 1]
- [Pro 2]

**Cons:**
- [Con 1]
- [Con 2]

---

### Option B — [Name]

[Description of the option.]

**Pros:**
- [Pro 1]

**Cons:**
- [Con 1]
- [Con 2]

---

### Option C — [Name] (optional)

[Description if a third option was evaluated.]

---

## Rationale

> Why was Option A chosen over the alternatives? Trace the reasoning.
> This is the section future readers care most about.

[Explain the reasoning. Reference the constraints from Context. Note any principles
(P1-P9) or rules that influenced the decision. Be honest about trade-offs accepted.]

---

## Consequences

### Positive
- [What improves as a result of this decision]
- [What becomes easier or safer]

### Negative / Trade-offs
- [What becomes harder, slower, or more constrained]
- [What technical debt is accepted]
- [What flexibility is given up]

### Neutral
- [Changes that are neither clearly positive nor negative]

---

## Implementation Notes (optional)

> Specific steps, constraints, or patterns that must be followed when implementing
> this decision. Include if the decision has non-obvious implementation requirements.

- [Implementation note 1]
- [Implementation note 2]

---

## Review Triggers (optional)

> Under what conditions should this decision be revisited?
> If none, omit this section.

This ADR should be reviewed if:
- [Trigger condition 1 — e.g., "a new tooling option emerges that addresses Con 1"]
- [Trigger condition 2]

---

## Related

- context/_DECISIONS_LOG.md — [date of related log entry, if any]
- docs/ADR/NNN-adr-related.md — [related ADR, if any]
- plans/_TODO.md — [related task, if any]
- [Any other relevant artifacts]

---

## Status Lifecycle

ADR status follows this progression. Only Accepted ADRs are considered authoritative.

| Status | Meaning |
|--------|---------|
| Proposed | Under discussion — not yet binding |
| Accepted | Decision is made and in effect |
| Deprecated | Still in effect but no longer recommended — supersession pending |
| Superseded by ADR-NNN | Replaced by a later decision — link to the new ADR |

**When superseding:** Update the old ADR's status field to "Superseded by ADR-NNN".
Do not delete or rewrite the old ADR — it is a historical record.

---

## ADR vs _DECISIONS_LOG.md — When to Use Each

| Signal | Use _DECISIONS_LOG.md | Create an ADR |
|--------|----------------------|---------------|
| Quick decision, low ceremony | yes | |
| Decision made in session flow | yes | |
| Significant architectural impact | | yes |
| Hard to reverse | | yes |
| Likely to be questioned later | | yes |
| Multiple real alternatives existed | | yes |
| Other decisions depend on this one | | yes |
| Affects more than one project | | yes |

When in doubt: log it first, promote to ADR if the decision keeps coming up.

---

## Validation Checklist

Before marking an ADR Accepted, confirm:

- [ ] number field matches the filename NNN prefix
- [ ] At least two options documented in Options Considered
- [ ] Rationale explains *why* the chosen option beats the alternatives — not just what was chosen
- [ ] Consequences section includes both positive and negative — no ADR has only upsides
- [ ] Status is set correctly
- [ ] Related entries added to context/_DECISIONS_LOG.md if a log entry existed first
- [ ] Filename follows NNN-adr-slug.md convention in docs/ADR/

---

## Integration with DFW Session Lifecycle

- **During WORK (Step 9):** When a significant decision is made, note it in context/_DECISIONS_LOG.md first. If it warrants an ADR, create the file before the session closes.
- **During CLOSE (Step 13):** Update context/_ACTIVE_CONTEXT.md to reference any ADRs created this session.
- **During CLOSE (Step 14):** Add ADR creation to plans/_TODO.md if it was identified but not completed.
- **Retrospective (Step 16):** ADR decisions surface in the decisions array of the retro-signals schema.

---

## Related Documents

- docs/DFW-CONSTITUTION.md — P4 (Explicit Over Implicit), P1 (Context Is Currency)
- docs/DFW-OPERATING-MANUAL.md — Section 8 (Session Lifecycle), Section 9 (Artifact Sequencing)
- context/_DECISIONS_LOG.md — lightweight decision log (use before promoting to ADR)
- Tools/templates/RETROSPECTIVE-TEMPLATE.md — Section 3 surfaces decision candidates

---

---

## Registration

When this file is created or updated, the following must also be updated:

- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Step 5 copy table (source: `Tools/templates/ADR-TEMPLATE.md`, destination: `<project>/docs/ADR/_TEMPLATE.md`)
- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Step 6 inline stub (confirm it defers to this file, not redefines inline)
- [ ] Any project already scaffolded before this template existed (manual copy required)

---

**Status**: Active  
**Maintained by**: DFW methodology team  
**Amendment history**: v1.0 — initial creation, 2026-03-01 (CS-11). Registration section backfilled 2026-03-01 (LOCAL RULE v0.10.0).
