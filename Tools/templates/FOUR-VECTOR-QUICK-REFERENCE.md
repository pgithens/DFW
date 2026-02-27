# Four-Vector Debug Framework — Quick Reference

**Version**: 1.0  
**Source**: Ported from Claude-Scratch `FOUR-VECTOR-QUICK-REFERENCE.md`  
**Added**: 2026-02-27 — `feat/cs-methodology-improvements`

> **Use this card every time a debug cycle exceeds 15 minutes or an agent makes a
> significant error.** The goal is system improvement, not blame. V3 requires honesty.

---

## When to Use

✅ Code generation was wrong  
✅ A plan failed  
✅ Output didn't match expectations  
✅ Debugging cycle > 15 minutes  
✅ Agent made an error that cost time  

For full analysis, use `X:\DFW\Tools\templates\DEBUG-POSTMORTEM-TEMPLATE.md`.

---

## The Four Vectors

### V1 — Output Quality (Agent Generation)
**Question**: Was the plan or code generation incorrect?

| Check for | Corrective Action |
|-----------|-------------------|
| Wrong algorithm chosen | Flag as anti-pattern in `CLAUDE.md` |
| Hallucinated API or method | Add validation checklist |
| Missed edge cases | Add `CLAUDE.md` warning |
| Stale knowledge applied | Update spec or context |
| Logic errors / type mismatches | Add output review step |

---

### V2 — Human Input Quality
**Question**: Was the human unclear or incomplete?

| Check for | Corrective Action |
|-----------|-------------------|
| Ambiguous language | Rewrite prompt — show improved version |
| Missing constraints | Add to prompt template |
| Assumed context not provided | Create checklist for this request type |
| Contradictory requirements | Update `docs/PROJECT_OVERVIEW.md` |
| Incomplete acceptance criteria | Add success criteria to template |

---

### V3 — Agent Behavior (Context Usage)
**Question**: Did the agent fail to use available context properly?

> ⚠️ **CRITICAL — Check this FIRST before scoring V2 or V4.**  
> Be honest. If the rule existed and was ignored, V3 owns it.

| Check for | Corrective Action |
|-----------|-------------------|
| Ignored rule in `CLAUDE.md` | Memory edit with specific learning |
| Missed relevant context | Add context-loading reminder |
| Didn't read referenced file | Add explicit read step to checklist |
| Lost context mid-conversation | Add context checkpoint to workflow |
| Failed to ask clarifying question | Add clarification trigger to `CLAUDE.md` |
| Overconfident / assumed knowledge | Add verification step |

**V3 Quick Self-Check** (do this before scoring):
- [ ] Did the rule/context exist and I ignored it?
- [ ] Did I read the relevant files?
- [ ] Did I consult `CLAUDE.md`?
- [ ] Did I ask for clarification when uncertain?

If ANY are "no" → V3 score should be significant.

---

### V4 — System / Guardrails
**Question**: Did the system fail to provide proper guardrails?

| Check for | Corrective Action |
|-----------|-------------------|
| Missing rule (should exist, doesn't) | Create new rule — specify text |
| Rule exists but too vague | Sharpen the rule |
| No validation step | Add to checklist |
| No test coverage | Add test |
| Handoff lost context | Update handoff template |
| Template inadequate | Amend template |
| No checklist for this scenario | Create checklist |

**V4 Quick Self-Check**:
- [ ] Is there a rule that should exist but doesn't?
- [ ] Is there a validation that should run but doesn't?
- [ ] Is a template missing guidance for this scenario?

If ANY are "yes" → V4 score should be significant.

---

## Scoring Rules

1. **Total must equal 100%** across all four vectors
2. **Be honest** — especially V3 (Agent Behavior)
3. **Assign by contribution**, not by who to blame
4. **> 10% = action required** — any vector above 10% must produce corrective actions
5. **Primary vector** = highest score = main focus for improvement

---

## Process

```
1. CAPTURE
   └─ What was expected vs. what happened

2. ANALYZE
   ├─ V3: Did I misuse context? ← CHECK THIS FIRST
   ├─ V1: Was output wrong?
   ├─ V2: Was input unclear?
   └─ V4: Did system fail?

3. SCORE
   └─ Assign % to each vector (must total 100%)

4. FIX NOW
   └─ Apply immediate corrections

5. FEED FORWARD
   └─ Buffer systemic improvements for session close
```

---

## Example

```
Failure: Deploy script created IAM role with S3 full access instead of read-only

V1 (Output)  = 20%  — Used s3:* as a lazy default
V2 (Human)   = 10%  — Said "S3 access" not "S3 read-only"
V3 (Agent)   = 40%  — CLAUDE.md rule "least privilege" existed and was ignored
V4 (System)  = 30%  — No IAM policy validation before applying
Total        = 100% ✅

Primary: V3 — agent ignored existing rule

Actions:
  V3: Memory edit: "Always enumerate IAM actions — never use wildcards"
  V4: New rule: "All IAM policies must list explicit actions"
  V4: Add IAM policy review to deploy checklist
```

---

## Common Mistakes

| ❌ Don't | ✅ Do |
|---------|-------|
| Blame V2 or V4 when V3 is the real issue | Check V3 first — honestly |
| Let scores not add to 100% | Force the math — it requires prioritization |
| Be defensive about V3 | This is blameless — honesty improves the system |
| Skip corrective actions | Every vector > 10% must produce actions |
| Be vague in analysis | Quote rules, show evidence, be specific |

---

## Integration with DFW Session Lifecycle

**During Session** (when a failure occurs):
1. Bug / error detected
2. Open `DEBUG-POSTMORTEM-TEMPLATE.md`
3. Four-vector analysis
4. Apply immediate fixes
5. Buffer systemic actions in `plans/_TODO.md`

**Session Close** (DFW Doctor CHECK 3):
- Governance Health check asks: "If AI made a significant error → was a postmortem created?"
- Corrective actions feed into `plans/_TODO.md` as `#source/dfw-feedback #route/dfw`

---

## Files

| File | Purpose |
|------|---------|
| `X:\DFW\Tools\templates\DEBUG-POSTMORTEM-TEMPLATE.md` | Full postmortem template |
| `X:\DFW\Tools\templates\FOUR-VECTOR-QUICK-REFERENCE.md` | This card |
| `X:\DFW\Tools\templates\schemas\corrective-actions.schema.json` | JSON schema for structured corrective actions |
| `X:\DFW\Tools\templates\schemas\retro-signals.schema.json` | JSON schema for retrospective signals |
| `docs/DFW-CONSTITUTION.md` | Section 3 "Failure Retrospective" rule |
| `docs/DFW-OPERATING-MANUAL.md` | Section 8 (Session Lifecycle), Section 15 (Skills Library) |

---

> **The goal is not blame — it is system improvement.**  
> Every failure is an opportunity to strengthen the flywheel.  
> Patterns from postmortems become rules that prevent recurrence.

---

**Status**: Active  
**Maintained by**: DFW methodology team  
**Ported from**: Claude-Scratch `FOUR-VECTOR-QUICK-REFERENCE.md`  
**Amendment history**: v1.0 — initial port, 2026-02-27
