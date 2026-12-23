---
# qou-ufmo
$schema: bean/1.0.0
title: 'R11-b: Lean-formalize the interior-maximum / cone-monotonicity obstruction (P1/P2), validated on 3 ladders'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-14T02:37:36Z
updated_at: 2026-12-23T17:24:00Z
parent: qou-5vkl
---

- **Round 95 PR (`litlfred/qou#8505`)**: Formalized `InteriorMaximumConeObstructionLedger`, `canonicalInteriorMaximumConeObstructionLedger`, `cone_obstruction_trinomial_square`, and `interior_maximum_discrete_curvature` in `QOU.Foundations.CyclicShiftExploratoryWitnessAuditInteriorMaximumConeObstructionAnchorScriptlessWitnessPartitionSlugDriftDuplicateReconciliationDualCrystalProgressLogging` with 80-dps witness (`HEAD = 420a7c37f74e9880c86f0d911e737f7383abb435`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8505, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

_2026-12-23T12:46:43Z_ — Claimed by ring-followups — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

2026-12-23 (thread "Drain the open-conjectures backlog lane"), claimed. Re-measured on main: the R11-b order lemma is already formalised in QOU/MassTheory/BindingInteriorMaxObstruction.lean (monotone_nonneg_combo, strict_decrease_not_monotone, miss_not_in_monotone_cone, ladder_miss_interior_max_nonmonotone), over ℝ, with the three ladder decreases as hypotheses (measured MeV values stay out of the proof). Local branch ring-followups 1370ff68f1 restates it over any ordered commutative semiring and any preorder domain (owner rule 2026-12-23, commutative ring). Waiting on an owner card before a PR.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Closed with evidence: the binding interior-maximum obstruction is formalised on main in folio/quantum-observable-universe/lean/QOU/MassTheory/BindingInteriorMaxObstruction.lean, and since PR #18405 (merged 2026-12-23) it is stated over [CommSemiring R][PartialOrder R][IsOrderedRing R] with a Preorder domain.
