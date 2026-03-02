# DFW Case Study Template — Pattern Promotion Evidence

**Version**: 1.0  
**Added**: 2026-03-01 — `feat/cs-methodology-improvements` (CS-10)

> **What is a case study?**
> A case study is the evidence artifact that bridges a retrospective pattern signal
> and a promoted skill. It assembles cross-session observations into a structured
> promotion argument.
>
> **It is NOT:**
> - A session narrative (that's the retrospective)
> - A how-to guide (that's the skill file)
> - A single-session observation (that's Retrospective Section 3)
>
> **Precondition:** A case study requires evidence from at least two distinct sessions
> or projects. If you only have one data point, you have a retrospective signal —
> not a case study. Return when you have a second observation.
>
> **Pipeline position:**
> ```
> Retrospective Section 3 (single session, scope: local)
>     → <project>/skills/skill-<slug>.md  ← creatable from single session
>         → Case Study (N≥2 sessions, evidence assembled, global promotion argued)
>             → Tools/skills/skill-<slug>.md (global promotion accepted)
> ```
> A project skill can be created immediately from a single retro signal.
> The case study is only required before global promotion — not before local skill creation.
>
> **Storage:** `research/NNN-analysis-<slug>.md`  
> **Naming:** Follows `NNN-type-slug.md` convention. Sequences within `research/`.  
> **Example:** `research/001-analysis-preflight-check-pattern.md`

---

## Usage

Fill in all mandatory sections. Keep each section to its defined scope — do not
let evidence bleed into analysis or analysis bleed into the skill stub.

The discipline here is deliberate: each section has a specific job. If you find
yourself writing narrative about what happened in a session, stop — that belongs
in the retrospective, not here.

---

## Template

```markdown
---
type: analysis
subtype: case-study
created: YYYY-MM-DDT00:00:00
updated: YYYY-MM-DD
sessionId: S<YYYYMMDD>_<HHMM>
project: <project-name>
pattern_name: <short kebab-case name for the pattern>
evidence_count: <number of sessions/observations>
promotion_recommendation: global | local | needs-more-data
tags: [#status/active, #priority/normal, #source/review]
---

# Case Study — [Pattern Name]

**Pattern**: [One sentence stating the pattern in imperative or descriptive form]  
**Evidence Count**: [N sessions / N projects]  
**Promotion Recommendation**: Global | Local | Needs More Data  
**Assembled**: YYYY-MM-DD  
**Assembled By**: [Agent/session that produced this case study]

---

## 1. Pattern Statement

> One paragraph maximum. State what the pattern is and when it applies.
> Write it as if seeding the Situation section of a future skill file —
> specific enough to be actionable, abstract enough to apply beyond one project.

[Pattern statement here.]

---

## 2. Evidence

> Reference only — do not restate session content here.
> Each row points to the retrospective file and the specific signal.
> Minimum two rows. If you cannot fill two rows, this is not ready for a case study.

| Session | Project | Retro File | Signal Reference | Outcome |
|---------|---------|------------|-----------------|---------|
| S<YYYYMMDD> | [project] | `context/NNN-retro-slug.md` | Section 3, Patterns — "[pattern name]" | [What happened when applied — one phrase] |
| S<YYYYMMDD> | [project] | `context/NNN-retro-slug.md` | Section 3, Patterns — "[pattern name]" | [What happened] |

**cross_project_candidates references** (if applicable):
List any `cross_project_candidates` entries from the retro-signals schema that
flagged this pattern. Include the session ID and promotion_recommendation value.

- Session S<YYYYMMDD>: `promotion_recommendation: promote_to_global` — [rationale from schema]

---

## 3. Analysis

> What is consistent across the evidence? What varies?
> This is the only section where interpretation is allowed.
> Keep it evidence-grounded — every claim should trace to a row in Section 2.

### What Is Consistent
- [Observation that holds across all evidence rows]
- [Observation that holds across all evidence rows]

### What Varies
- [Aspect that differs between observations — note if this affects promotion scope]

### Failure Modes Observed
> Were there cases where the pattern was applied and didn't work?
> If yes, document them — they define the "When NOT to Use It" section of the skill.

- [Failure mode, if any — or "None observed in this evidence set"]

---

## 4. Promotion Recommendation

> One of three outcomes. Choose one and justify it in one paragraph.
> Do not hedge — if the evidence is insufficient, say "Needs More Data" and
> state what additional evidence would change the recommendation.

**Recommendation**: Global | Local | Needs More Data

**Justification**: [Why this recommendation follows from the evidence. Reference
specific rows from Section 2. If recommending Global, confirm: applied in ≥2
sessions, no conflicts with existing global skills or rules, abstraction level
holds beyond this project.]

**If Needs More Data**: [What specific additional evidence would move this to
Global or Local? How many more sessions? What conditions?]

---

## 5. Proposed Skill Stub

> This section seeds the skill file — it does NOT replace it.
> Fill in Situation and a one-paragraph Approach only.
> The full skill file is a separate artifact created after this case study
> is reviewed and the promotion recommendation is accepted.

**Proposed skill filename**: `skill-<slug>.md`  
**Proposed scope**: `Tools/skills/` (global) | `<project>/skills/` (local)

### Situation
[When should an agent reach for this skill? Be specific about the trigger condition.]

### Approach (summary only)
[One paragraph describing the core approach. Not step-by-step — that goes in the
full skill file. This is enough for a reviewer to evaluate whether the pattern
is worth promoting.]

---

## 6. Open Questions

> What is unresolved? What would change the promotion recommendation?
> Tag methodology gaps with `#source/ambiguity #route/dfw`.

- [Question 1]
- [Question 2 — if none, write "None — recommendation is ready for review"]

---

## 7. Next Steps

- [ ] Human reviews promotion recommendation
- [ ] If approved: create `skill-<slug>.md` using Section 5 stub as seed
- [ ] If global: copy to `Tools/skills/` and update `Tools/skills/README.md`
- [ ] Update this case study's frontmatter `promotion_recommendation` to reflect final decision
- [ ] Mark this file `#status/done` once skill is created
```

---

## What Makes a Strong Case Study

**Strong:**
- Evidence rows reference specific retro files and signal locations — not vague recollections
- Analysis section makes claims that trace directly to evidence rows
- Failure modes are documented if observed — they sharpen the "When NOT to Use It" section of the eventual skill
- Proposed skill stub is genuinely minimal — Situation and one-paragraph Approach only

**Weak (fix before review):**
- Evidence from only one session — add a second or downgrade to a retro signal and wait
- Analysis section restates what the retrospectives said — it should interpret across them, not restate each
- Proposed skill stub is a complete skill file — the full skill is a separate artifact created after promotion is accepted
- Promotion recommendation is "global" with no justification — every claim must trace to a row in Section 2

---

## Validation Checklist

Before submitting for human review, confirm:

- [ ] Evidence table has at least two rows from distinct sessions
- [ ] Every claim in Section 3 (Analysis) traces to a specific evidence row
- [ ] Failure modes documented or explicitly noted as "None observed"
- [ ] Promotion recommendation is one of three values — not hedged
- [ ] Proposed skill stub contains only Situation + one-paragraph Approach
- [ ] Next steps checklist is filled in
- [ ] `type: analysis` and `subtype: case-study` in frontmatter
- [ ] Filename follows `NNN-analysis-<slug>.md` in `research/`

---

## Related Documents

- `docs/DFW-CONSTITUTION.md` — P6 (Feedback Closes the Loop), P9 (Measure Before Optimizing)
- `docs/DFW-OPERATING-MANUAL.md` — Section 15 (Skills Library), Section 15.4 (Skill Lifecycle)
- `Tools/templates/RETROSPECTIVE-TEMPLATE.md` — Section 3 is the source of pattern signals
- `Tools/templates/schemas/retro-signals.schema.json` — `patterns` and `cross_project_candidates` arrays feed Section 2
- `Tools/skills/README.md` — destination index when promotion is accepted

---

## Registration

When this file is created or updated, the following must also be updated:

- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Step 5 copy table (source: `Tools/templates/CASE-STUDY-TEMPLATE.md`, destination: `<project>/research/_CASE-STUDY-TEMPLATE.md`)
- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Section 9 artifact type table: confirm `analysis` type covers case studies or add `subtype` note
- [ ] `Tools/Manuals/DFW-OPERATING-MANUAL.md` — Section 15.4 (Skill Lifecycle) promotion path: confirm case study is referenced as the bridge artifact

---

**Status**: Active  
**Maintained by**: DFW methodology team  
**Amendment history**: v1.0 — initial creation, 2026-03-01 (CS-10). Scope deliberately narrow: evidence assembly and promotion argument only — not narrative, not skill documentation.
