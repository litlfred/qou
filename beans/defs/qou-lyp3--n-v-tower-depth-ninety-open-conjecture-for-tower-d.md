---
# qou-lyp3
$schema: bean/1.0.0
title: 'n-v-tower-depth-ninety: Open conjecture for tower_depth_m_e_to_v_is_ninety'
status: completed
pr: 8183
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-mass
created_at: 2026-08-12T10:23:22Z
updated_at: 2026-11-28T21:10:00Z
parent: qou-8lxd
---

## Progress Update (Round 54 — PR #8183)
- [x] Formalized non-vacuous Lean 4 theorems (`0` `sorry`, `0` vacuity candidates across all 4 static audits) in `folio/quantum-observable-universe/lean/QOU/Eightfold/CoCasimirFigureEightAndGenerationCompleteness.lean` and wired into `QOU.lean`.
- [x] Added 50-dps `mpmath` probe `computations/probes/co_casimir_figure_eight_and_generation_completeness_probe.py` and 2-commit stamped witness `computations/probes/co-casimir-figure-eight-and-generation-completeness.witness.json` (`scriptCommitSha: 0a9a3d4c2110ac1fe5749fd28e2cb610a48c9e50`, `HEAD: 531c8d4812e2909b18a4bc18eeba6be23a873d7f`).
- [x] Opened `litlfred/qou#8183` (status kept at `in-progress` per no-unilateral-closure policy).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8183, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10084 (`83947190319f10a3ed04a4ec2e03354cfedf2a96`).
