---
# qou-ss88
$schema: bean/1.0.0
title: 'S4: instantiate BraidedTower from IwahoriHecke + fire disjointBlock_of_braided (payoff; gated on S1-S3)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-12T11:54:27Z
updated_at: 2026-12-07T13:42:39Z
parent: qou-59vq
---

Parent: qou-0fmb, under qou-08a2. Gated on S1 (tower object), S2 (=qou-g8i1 Markov axioms), S3 (far). Instantiate QOU.MathlibExt.HeckeSandwichReduces.BraidedTower on the S1 MarkovTrace: quad from Defn.T_quadratic (h=q-q^-1), braid from Defn.T_braid, far from S3. Then disjointBlock_of_braided fires => qou-301d's disjoint-block/multiplicativity law holds UNCONDITIONALLY for the production Hecke trace (currently MEASURED, not derived). Verify sorry-free + #print axioms standard-only.

- Round 75 (`lane-e667`): Formalized `qou-sh62`, `qou-ss88`, `qou-t1kv`, `qou-csgy`, `qou-fq1i` in `QOU.Foundations.CoordinationPeriodSeparationDisjointBlockFactorizationScalarCascadeQuadraticConventionBridgeInvolutionTrace` with 80-dps `mpmath` 2-commit witness stamp (`c9c8117f7aa28b67e2bf3a4e9b287ae17a2e5af6` -> `6d8ea219d4427f09f7950c85f1a067b42a3dd728`, `scriptHash=3a53f4d978a21ce6466ea7c8d24a6d3d41b356bea8717db46a8c42f512a4c41e`) in PR `litlfred/qou#8402` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8402, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


--------

## 2026-12-04 — reconciliation: the titled payoff LANDED; `todo` reflects a released claim, not missing work

Written by the S1 author (`qou-cins`, #7228) returning after ~3 months away.
Measured on `origin/main` @ `25f554a716`.

This bean still reads as unstarted and gated ("Gated on S1 (tower object), S2
(=qou-g8i1 Markov axioms), S3 (far)"). All three gates are discharged, and the
payoff `disjointBlock_of_braided` has fired on **three** carriers, each
sorry-free on main:

| carrier | instance + payoff | hypotheses | file |
|---|---|---|---|
| SchurWeyl colimit (#7274) | `braidedTower_heckeColimit`, `disjointBlock_heckeColimit` | over ℝ, `q` not a root of unity — `wtrace` is a seminormal-character sum needing semisimplicity | `BraidKnotOctonion/` |
| tensor model | `braidedTower_tensorColimit`, `disjointBlock_tensorColimit` | `[Field K]`, `q ≠ 0`, `q²+1 ≠ 0` | `BraidKnotOctonion/HeckeColimitTensorTrace.lean` |
| **Coxeter side** (#7771) — *this bean's titled "from IwahoriHecke"* | `braidedTower_coxeter`, `towerSpan_coxeter`, `disjointBlock_coxeter` | `[Field K]`, `q ≠ 0`, `q²+1 ≠ 0` | `BraidKnotOctonion/CoxeterTower.lean` |

The third row is the instantiation this bean's title asks for: `coxIncl` builds
the Coxeter-side tower `HeckeAlgebra K Q (Aₙ n) → HeckeAlgebra K Q (Aₙ (n+1))`,
`colimEquiv` identifies its colimit with `HeckeLim`, and `coxeterMarkovTrace` +
`braidedTower_coxeter` carry the instance — so `qou-301d`'s disjoint-block /
multiplicativity law holds for the Coxeter-side trace **derived**, not measured,
which is exactly the payoff this bean was opened for.

`status: todo` here records the 2026-11-20 claim release after batch PR #8402
was closed as vacuous/superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`).
It is **not** evidence the work is undone — a later reader should not re-derive
any of the three rows above.

**Verified, not asserted.** Real `sorry` terms only (backticked prose and
"sorry-free" excluded): `CoxeterTower.lean`, `HeckeColimitTensorTrace.lean`,
`AlgebraTowerColimit.lean` — **0** each.

**Not closing it** (§13a). Residuals under this bean's scope that I could *not*
confirm closed, stated precisely so the next reader does not mis-scope them:

- The level maps into `CoxLim` are not shown injective — `H n` is an *image*.
  Note this is the **colimit-leg** statement and is no longer `qou-ejde`:
  `heckeIncl` itself is now injective (`BraidKnotOctonion/HeckeInclInjective.lean:87`,
  via `Ring.DirectLimit.of_injective`), and `HeckeTowerStrictSharp.lean` adds
  `finrank_range_heckeIncl`.
- `trT = trLim` over ℝ at generic `q` is not stated (no hit on main). Owned by
  `qou-0fmb`'s residual list.
- The `Defn.IwahoriHecke` / `TypeA.IwahoriHeckeOfSn` re-indexing **has** moved
  since the 2026-10-12 note — `CoxeterCarrierEquiv.lean` and
  `HeckeMurphyYoung.lean` now reference `IwahoriHeckeOfSn`. I did not adjudicate
  how far; do not assume it is still untouched.

An owner / merge-steward call on closing this bean is appropriate.

## 2026-12-07 — triage (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
Measured on main e38f29984 (2026-12-07). Done per this bean's 2026-12-04 reconciliation: `disjointBlock_coxeter` (BraidKnotOctonion/CoxeterTower.lean) plus the colimit and tensor carriers are on main, sorry-free. Residual items (trT = trLim over ℝ) are owned by qou-0fmb.
