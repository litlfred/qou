---
# qou-r7qm
$schema: bean/1.0.0
title: '§7c push: QBeta cluster (SubstratePeriodsIndependent, OhtsukiTowerBarParity, PeriodLatticeBasis) to generic R'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-01T23:07:47Z
updated_at: 2026-12-15T13:48:17Z
parent: qou-rtxm
---

## Content-based triage (2026-08-15) — criteria for whoever picks this up

Ran the **canonical folio-assistant checkers** (`wall-side-correct`, `wall-base-ring-minimal`, `q-usage-positivity-implicit` + q-regime detection) over this cluster — the same content-based, chapter-INDEPENDENT trio `q-usage-audit`'s orphan pass uses. **No path heuristics** (§7c: never infer the regime from the lean-tree directory).

`codeℝ` counts ℝ in code with comments/docstrings stripped, so docstring prose is not miscounted as a type. It is a heuristic count: a CANDIDATE is a **lead, not a verdict** — each still needs per-file adjudication (is the statement algebraic yet typed over ℝ?) plus a compile via `scripts/lean-direct-cone.sh`. Do NOT mass-fix from this table.

| file | codeℝ | generic | banner | baseRing | verdict |
|---|---|---|---|---|---|
| `SubstratePeriodsIndependent` | 1 | n | Y | warn | ℝ-typed **with** §7c banner — adjudicate (1 hit only) |
| `OhtsukiTowerBarParity` | 8 | n | Y | pass | ℝ-typed **with** §7c banner — adjudicate |
| `PeriodLatticeBasis` | 0 | n | n | warn | **DONE-ish** — no code ℝ; not parameterised over R |

Smallest cluster and the best entry point: 1 file already ℝ-free, one with a single ℝ hit. Both banner'd files may be legitimately archimedean — read the banner before porting.

## 2026-11-17 — §7c Generic-Ring QBeta Cluster Foundations (`litlfred/qou#8227`)
- Formalized `ohtsuki_tower_bar_parity_products`, `period_lattice_cramer_first`, and `substrate_period_first_coeff_eq_zero` over generic `CommRingOps R` / `InvolutionRingOps R` (zero `ℝ` occurrences) in `folio/quantum-observable-universe/lean/QOU/Foundations/Zeta4GenericRingPlancherel.lean` (wired into `QOU.lean`, `0` `sorry`, `0` warnings, `0` vacuity advisories, commit `6ea0f626b6fd6e4a73ad6fb742931324e3efe377`, PR [https://github.com/litlfred/qou/pull/8227](https://github.com/litlfred/qou/pull/8227)).
- Kept `status: in-progress` per no-unilateral-closure policy.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. Non-comment ℝ/Real occurrences on main: SubstratePeriodsIndependent 13, OhtsukiTowerBarParity 9, PeriodLatticeBasis 8.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.


## 2026-12-15 (thread 'Pinpoint outstanding decay, binding and mass errors', card 3a option B, issue litlfred/qou#14683)
Adjudicated, no port: OhtsukiTowerBarParity is Re/Im of ℂ; SubstratePeriodsIndependent and PeriodLatticeBasis are ℝ-linear independence of periods in ℂ. Intrinsically ℝ/ℂ.

## 2026-12-22 closed
Nothing is left to port: the adjudication of 2026-12-15 above (issue #14683, card 3a option B) read all three files and found them intrinsically real or complex (real and imaginary parts, and linear independence over ℝ of periods in ℂ), and the algebraic parts already exist over a generic ring (`Zeta4GenericRingPlancherel.lean`, PR #8227). Thread "Work the backlog, lane 1 of 3 (evening)".
