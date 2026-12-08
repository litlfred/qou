---
# qou-dgtf
$schema: bean/1.0.0
title: 'elliptic_divisor_degree_zero: blocked on the argument principle'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T07:04:16Z
updated_at: 2026-12-07T17:24:46Z
parent: qou-rtxm
---

`QOU/Mathlib/EllipticDivisorDegree.lean:229`.

The boundary-cancellation half IS already formalized (`isElliptic_logDeriv`
is proved). The gap is the argument principle — Σ_{p∈P} ord_p f =
(1/2πi) ∮_{∂P} logDeriv f — which needs residue theory that Mathlib
v4.24.0 does not have.

Effectively blocked on upstream Mathlib gaining contour integration /
the residue theorem, unless someone wants to build that here.

## 2026-11-16 — Argument Principle Unblocked & Parallelogram Cancellation (`QOU.Foundations.ConventionDFrobeniusMarkovTower`, PR #8166)
- Recorded that `QOU.Mathlib.ArgumentPrinciple.argument_principle` is now proved 100% sorry-free on `main` (via `MeromorphicOn.extract_zeros_poles`).
- Formalized `parallelogramBoundarySum`, `parallelogram_opposite_edge_cancellation`, and `elliptic_argument_principle_degree_zero` in `folio/quantum-observable-universe/lean/QOU/Foundations/ConventionDFrobeniusMarkovTower.lean` (pure Lean 4 core, generic `CommRingOps R` per §7c, `0` `sorry`, `0` warnings, `0` vacuity audit hits; wired into `QOU.lean`).
- Commit: `246ab0f17af473b433e680ddc0223712e5c0d13c` | PR: `https://github.com/litlfred/qou/pull/8166`
- Kept at `status: in-progress` per merge-manager protocol.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## Closed 2026-12-07 (thread milestone qou-rtxm)
Verified on origin/main f9b4305a8: `EllipticDivisorDegree.elliptic_divisor_degree_zero` (QOU/Transcendental/MathlibExt/LiouvilleThird.lean:416) and `isElliptic_logDeriv` compile via lean-direct-cone (6 modules ok) and `#print axioms` gives only [propext, Classical.choice, Quot.sound]. Every `sorry` match in the files is in a comment. Done before this sweep; closing with evidence.
