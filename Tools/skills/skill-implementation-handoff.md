---
type: skill
scope: global
created: 2026-03-01
updated: 2026-03-01
status: active
related_rule: "Implementation Handoffs Require a Pre-Execution Spec (CLAUDE.md LOCAL RULE CANDIDATE v0.9.0)"
promoted_from: dfwp
promoted_session: S20260301
tags: [skill, scope/global]
---

# Skill — Implementation Handoff

## Situation

Reach for this skill when handing off implementation work to an execution agent
(Cursor, Claude Code) at the end of a planning session. The planning is complete,
the artifacts are analyzed, and you are writing the handoff before any tool transition.

Specifically applies when the receiving agent will:
- Create or modify files in a project
- Execute scripts or automation
- Port, refactor, or scaffold code

## Approach

Complete all steps before the tool transition occurs. The handoff is the last act
of the planning phase — not a summary written after the fact.

**Step 1 — Per-artifact pre-flight checklist**
For each artifact the receiving agent will create or modify, run and record the
three-gate pre-flight check (see `skill-preflight-check.md`):
- Gate 1: Principle trace
- Gate 2: No contradictions
- Gate 3: Scope fit

Record each result as PASS or FAIL with a one-line note. A FAIL must be resolved
before including the artifact in the handoff scope.

**Step 2 — Security gate (scripts and external-path files)**
For any artifact that touches external paths, credentials, or system configuration:
- Confirm it stays within the Target Directory (Constitution Section 4.3)
- Confirm no secret values are referenced directly (Constitution Section 3, Secrets Are Sacred)
- Confirm any git operations use cd-before-git convention
- Record PASS or FAIL explicitly — do not leave this implicit

**Step 3 — Acceptance criteria**
Write criteria the receiving agent can verify without asking:
- Each criterion must be testable, not subjective ("file exists at path X" not "looks good")
- Cover both the happy path (what success looks like) and the boundary (what must not change)
- Include at minimum: files created/modified, no unintended side effects, security gate items verified

**Step 4 — Write the handoff artifact**
Use `Tools/templates/HANDOFF-TEMPLATE.md`. The handoff MUST include:
- Pre-flight results from Step 1 (in the Constraints section)
- Security gate results from Step 2 (in the Constraints section)
- Acceptance criteria from Step 3 (in the Intent section)
- All files involved with absolute or project-root-relative paths
- Session ID for traceability

**Step 5 — Timing check**
Before closing: can the receiving agent start without asking a single question?
If no — the handoff is incomplete. Identify the gap and fill it.

## Why It Works

Execution agents operate with higher autonomy than planning agents. Without a
pre-execution spec, the handoff implicitly transfers decision-making authority
to the agent for everything not explicitly specified. A well-structured handoff
makes the authority transfer explicit and bounded.

The per-artifact pre-flight and security gate are not bureaucracy — they are the
planning agent's final QA pass before handing over. Catching a scope violation or
security issue at handoff time costs minutes. Catching it after the execution agent
has run costs much more.

Traces to: P2 (Humans Steer — the spec is how humans retain steering during
autonomous execution), P4 (Explicit Over Implicit), P1 (context survives the
tool boundary).

## When NOT to Use It

- Handoffs between planning agents (Claude Desktop → Claude Desktop) — these
  don't involve autonomous file creation, so the security gate is not needed.
  Use a standard Type 2 session-end handoff instead.
- Trivial one-file changes where the receiving agent has no decisions to make
  — a handoff is still required, but the full pre-flight and security gate can
  be condensed to a single confirmation note.

## Example

From session S20260301, CS-12 pre-flight analysis produced this structure for
the eventual Cursor handoff:

> **Per-artifact pre-flight:**
> - `Tools/scripts/Sync-Skills.ps1` — Gate 1: P8 ✅, Gate 2: no conflicts ✅,
>   Gate 3: Tools/scripts/ scope ✅. PASS.
> - `Tools/scripts/Validate-Structure.ps1` — Gate 1: P9 ✅, Gate 2: no conflicts ✅,
>   Gate 3: Tools/scripts/ scope ✅. PASS.
>
> **Security gate:**
> - Both scripts stay within Target Directory ✅
> - No credential references ✅
> - Git operations: N/A for these scripts ✅
>
> **Acceptance criteria:**
> - [ ] Sync-Skills.ps1 copies from Tools/skills/ to .cursor/skills/ correctly
> - [ ] Dry-run mode exits 0 with no file writes
> - [ ] No files written outside project root

## Related Rule

Implementation Handoffs Require a Pre-Execution Spec (DFWP CLAUDE.md LOCAL RULE
CANDIDATE v0.9.0) — this skill is the how-to companion to that rule. The rule
states the obligation; this skill describes how to fulfill it.

## Related Skills

- `skill-preflight-check.md` — Step 1 of this skill uses the pre-flight check
  skill directly

---

## Registration

When this file is created or updated, the following must also be updated:

- [ ] `Tools/skills/README.md` — index table (skill name, trigger, filename)
- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Section 15.6 index reference if section-level changes are made
- [ ] DFWP `CLAUDE.md` — LOCAL RULE CANDIDATE validation questions (once CS-12 handoff executes, update whether this skill matched the rule's intent)

---

**Status**: Active  
**Maintained by**: DFW methodology team  
**Amendment history**: v1.0 — initial creation, 2026-03-01. Companion skill to LOCAL RULE CANDIDATE added CLAUDE.md v0.9.0 this session.
