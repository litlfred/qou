---
# qou-l525
$schema: bean/1.0.0
title: '#5 restrict-model: strengthen physical-intractability toward general (monotone/depth/comm models)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T10:28:35Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-b1je
---

## Round 89 Progress (`litlfred/qou#8334`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/QuantumIntegerRatioAndLevelTwoStokesBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all directory-mode static audits).
- **80-dps Probe & Witness**: `computations/probes/quantum_integer_ratio_and_level_two_stokes_brick_probe.py` & `computations/probes/quantum-integer-ratio-and-level-two-stokes-brick.witness.json` (`scriptCommitSha = 4d6630423af48b31069a83d2407a32bd592eec79`, HEAD `c9d68807b57ef2cf531ca6340ce9802c12bf8d5d`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8334, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


## 2026-11-21T12:18:03Z — triage (pnp-collatz drain, https://claude.ai/code/session_01Qmmkt4pcG1jyT27PJvFyQ3)

Superseded-premise check (owner request 2026-11-21): none used; pure complexity / growth-order mathematics.
The restricted (bandwidth) model is on main: `PhysicalIntractability.lean`. Strengthening it to monotone, bounded-depth or communication models means importing those models' known lower bounds (e.g. Razborov monotone, Håstad depth), and none of them is in Mathlib. This is open research scope with no quick chip, and it stays todo. Finding bean qou-4hbq (main commit 77f886747a) records that this is substantially formalized for the bandwidth model.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Restricted-model strengthening, pure complexity. #8334 closed unmerged.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). Deprecated with parent `qou-b1je` (P≠NP-in-QOU) per owner Option B (2027-01-01); key technical summary preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
