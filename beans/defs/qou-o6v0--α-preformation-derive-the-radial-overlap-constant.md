---
# qou-o6v0
$schema: bean/1.0.0
title: 'α preformation: derive the radial-overlap constant κ (quasi-spin ratios only so far)'
status: todo
type: task
priority: normal
tags:
    - alpha-decay
    - compute-accuracy
created_at: 2026-12-20T11:05:53Z
updated_at: 2026-12-24T14:25:28Z
parent: qou-myts
---

Split from qou-q0gw (2026-12-20). Quasi-spin W = N(Ω−N+1) fixes S(212Po)/S(210Po)=5 and S(214Po)/S(210Po)=8 (−0.21, −0.22 dex vs empirical 8.09, 13.14); the absolute radial-overlap constant κ is not derived. Witness computations/probes/coulomb_alpha_one_radius/coulomb-alpha-one-radius.witness.json (P1); Lean QOU/Nuclear/AlphaSeniorityPreformation.lean. Derive, no fit.

_2026-12-22T11:53:56Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — duplicate merge (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Duplicate `qou-s3mt` merged in and scrapped.** Its body is the same as this bean's up to wording (quoted on `qou-s3mt`), and it had no notes beyond its claim. This is the one bean for the question, as `qou-q0gw` line 67 names it. Released to `todo`.

## Progress 2026-12-24T14:25:28Z (PR #18656 merged; kept open)

- **PR #18656** (`39fabd5f89`, MERGED, closes #18655): landed norm operator (`AlphaNormOperator`/`AlphaPauliWeight`) and `212Po` shortfall split; absolute radial-overlap constant `kappa` remains open.
