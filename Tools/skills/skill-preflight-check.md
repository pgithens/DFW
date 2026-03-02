---
type: skill
scope: global
created: 2026-03-01
updated: 2026-03-01
status: active
related_rule: "Constitution Is Append-Only"
promoted_from: dfwp
promoted_session: S20260301
tags: [skill, scope/global]
---

# Skill — Pre-Flight Check

## Situation

Reach for this skill before creating any new DFW artifact that has downstream
obligations or methodology impact: templates, rules, principles, Operating Manual
sections, constitution amendments, or global documents.

Not required for: sequenced session artifacts (handoffs, retros, ADRs, research)
— those are project-local outputs, not methodology-level additions.

## Approach

Run all three gates in order. An artifact that fails any gate must be revised
or rejected before work begins. Do not proceed on a partial pass.

**Gate 1 — Principle Trace**
Can the artifact be traced to at least one of P1-P9?
- Identify which principle(s) motivate it
- If no clean trace exists, the artifact likely doesn't belong in DFW
- A thin trace (one principle, weakly) is a flag — document it and validate carefully

**Gate 2 — No Contradictions**
Does the artifact conflict with any existing rule, convention, or template?
- Check constitution Section 1 (principles) and Section 3 (rules)
- Check the Operating Manual for related sections
- Check existing templates for overlap
- If contradiction found: revise the artifact, not the existing rule

**Gate 3 — Scope Fit**
Does the artifact live at the right tier and route context correctly?
- Global (Tools/) vs. project-local vs. subproject?
- Correct target directory for the artifact type?
- Does it respect P7 (Scope Boundaries Are Sacred)?

**Record the result** — document pass/fail for each gate in the artifact's
creation notes, the session TODO entry, or the handoff if handing off to another
agent. A pre-flight result that lives only in chat is not a pre-flight result.

## Why It Works

Without a pre-flight check, methodology additions can:
- Duplicate existing rules under different names (contradiction by omission)
- Land in the wrong scope tier and pollute global vs. project separation (P7 violation)
- Add overhead with no principle justification (entropy without value)

The three-gate structure is the minimum viable check. Principle trace ensures
motivation. Contradiction check ensures coherence. Scope fit ensures the artifact
doesn't create P7 drift. All three are necessary — passing two of three is a fail.

Traces to: P4 (Explicit Over Implicit), P7 (Scope Boundaries Are Sacred),
P1 (Context Is Currency — a bad artifact pollutes the context fund).

## When NOT to Use It

- Sequenced session artifacts (handoffs, retros, ADRs, research notes) — these
  are outputs, not methodology additions. They don't need pre-flight.
- Trivial edits (typo fixes, formatting, appending content to existing files)
- Emergency hotfixes where the change is clearly additive and non-contradictory
  — but document that pre-flight was skipped and why

## Example

From session S20260301, CS-9 (Retrospective Template):

> **Gate 1 — Principle trace:** P6 (feedback closes the loop), P1 (retrospective
> context survives session). Traces cleanly. ✅
>
> **Gate 2 — No contradictions:** Complements retro-signals schema (Markdown =
> narrative, schema = machine-readable). Paired by sessionId, not overlapping.
> Does not conflict with Doctor CHECK 4 or Failure Retrospective rule. ✅
>
> **Gate 3 — Scope fit:** `Tools/templates/` is correct — global template,
> not project-specific. ✅
>
> **Result: PASS.** Proceeded to create RETROSPECTIVE-TEMPLATE.md v1.0.

## Related Rule

Constitution Is Append-Only (DFW-CONSTITUTION.md Section 3) — the pre-flight
check is the gate that enforces this rule in practice. A change that fails Gate 2
would violate append-only if it contradicted an existing principle.

## Related Skills

- `skill-implementation-handoff.md` — the implementation handoff skill includes
  its own per-artifact pre-flight checklist, which uses this same three-gate structure

---

## Registration

When this file is created or updated, the following must also be updated:

- [ ] `Tools/skills/README.md` — index table (skill name, trigger, filename)
- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Section 15.6 index reference if section-level changes are made

---

**Status**: Active  
**Maintained by**: DFW methodology team  
**Amendment history**: v1.0 — initial creation, 2026-03-01. Promoted from DFWP session S20260301 after four successful applications in same session.
