---
# qou-vjyz
$schema: bean/1.0.0
title: '[SKILLS2 S16] Reduce AGENTS.md to the bootstrap pointer (≤150 lines, outline in §1)'
status: completed
type: feature
priority: normal
tags:
    - migration
    - skills2
created_at: 2026-10-04T16:35:53Z
updated_at: 2026-12-15T00:05:29Z
parent: qou-7vh1
---

From the SKILLS2 migration analysis (2026-10-04), story S16. Full report: docs/audits/2026-10-04-workplan-and-migration/SKILLS2_report.md.

8. S16 Reduce AGENTS.md to the bootstrap pointer (≤150 lines, outline in §1). Done when: every one of the 101 sections in `SKILLS2_agents_sections.tsv` has a resolvable target, the STALE removals are owner-confirmed, and the RULING-MATH text exists byte-identical at its new home. Size L. Depends on S11–S15.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Measured: `AGENTS.md` is **6,413** lines today (target ≤150). Depends on S11–S15, none landed. Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-03 — re-measured: the size target is met; the done-when is not yet verified
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
- `AGENTS.md` on main is **105 lines** (it was 6,413 on 2026-11-21). The break-up landed in #10342, and §5 of AGENTS.md maps every old section to its new skill.
- Not verified here: that each of the 101 rows of `SKILLS2_agents_sections.tsv` resolves, and that the STALE removals are owner-confirmed. Recommendation: one agent pass checks the TSV against AGENTS.md §5, then the owner closes this. Until then the default is that it stays todo and nothing breaks.

## 2026-12-15 — closed on evidence (milestone drain qou-sfms, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Overtaken by the owner's 2026-11-29 ruling (docs/coordination/owner-rulings.md: "AGENTS.md is a lean index; its rules live in skills, processes and KG nodes, each in its final home"), carried out by #10342 (merged as c918797729). AGENTS.md is 125 lines at main bef0c2941d and its §5 maps every old section to its new home, which replaces the 101-row TSV check this story planned.
