---
# qou-dilv
$schema: bean/1.0.0
title: 'PROBE A2: Xuhua He cocenter -> HH^1 class-polynomial lift'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T17:20:59Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-b1je
---

He-Nie give a min-length conjugacy-class basis of HH_0(H_n(q)). Attack: is there an analogous class-polynomial basis for HH^1 at roots of unity whose non-vanishing is checkable? A formalizable extension of the cocenter machinery already cited in CocenterTraceFactor. Cheaper structural route to the same fibre-level HH^1 as A1. NECESSARY not sufficient.

## Round 85 Progress (`litlfred/qou#8312`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/SurrealGradeSqueezeAndBarChainTorsionBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all 7 static audits).
- **80-dps Probe & Witness**: `computations/probes/surreal_grade_squeeze_and_bar_chain_torsion_brick_probe.py` & `computations/probes/surreal-grade-squeeze-and-bar-chain-torsion-brick.witness.json` (`scriptCommitSha = 97adfc3139b01f6834713637c8c180e84b157659`, HEAD `788d96d10c679066e399232d2279c6981861a63b`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8312, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. He cocenter -> HH^1 lift, pure algebra. #8312 closed unmerged.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). Deprecated with parent `qou-b1je` (P≠NP-in-QOU) per owner Option B (2027-01-01); key technical summary preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
