/-
-- Scope (c₃): `c₃ = 0.297 MeV` in this file is the retired value on the `grouped` intra-nucleon word (convention C). The computed A=3 cluster energy on the canonical `borromean` word at convention D is `0.1915 MeV` (witness computations/deltalambda/borromean-h9-magnitude-lift.witness.json, read by computations/a3_cluster_c3.py; bean qou-cds5). The statements here are about the number 0.297 and are left unchanged.
# A=3 binding precision: the bounded-coefficient order lemma

Writing the 3-body cluster as `c₃·(1 + a₁h² + a₂h⁴ + …)` with `h = q−q⁻¹`, a single higher-order
term whose coefficient is bounded by `|a| ≤ B` contributes at most `B·c·h²` in magnitude
(`bounded_order_term_le`). That is the only machine-checked content of this file, and it is generic:
it holds over any linearly ordered field and contains no measured value.

**Retired 2026-12-04 (owner card "All 7 fixes", 07:54Z; red-team
`docs/audits/2026-12-04-gg-derivation-chain-red-team.md` item 9, bean `qou-gmts`).** This file used
to carry four further theorems — `bounded_tail_lt_miss`, `required_coeff_gt_thirteen`,
`graded_baseline_dominates` and the capstone `a3_precision_needs_leading_channel` — each a `norm_num`
over measured or fitted literals (`3.8128` the AME ratio `B(³H)/B(²H)`, `0.17376892`, `0.297`,
`0.0437062`, `3.3420311`). Measured values never enter a formal proof
(`req:content-lifecycle#no-measured-values-in-proofs`), so they were moved to the Recycle Bin
(`fsh-guts/retired-decls/2026-12-04-gg-red-team/lean/QOU/MassTheory/A3PrecisionOrderSeparation.lean`,
bin commit `e9772f65b`). The numeric comparison they made — bounded tail vs the miss, the required
`h⁶` coefficient, the graded-baseline fraction — is a measurement and lives in the mpmath probe
`computations/deltalambda/a3_precision_order_decomposition_probe.py`, which asserts all three. The
`|aₖ| ≤ 2` coefficient bound used there is an assumption of the probe, not a result.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs

namespace QOU.MassTheory.A3PrecisionOrderSeparation

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Bounded coefficient ⇒ bounded higher-order contribution.** A higher-order cluster term
`a · c · h²` with a coefficient bounded by `|a| ≤ B` contributes at most `B · c · h²` in magnitude
(for `0 ≤ c`, `0 ≤ h²`). -/
theorem bounded_order_term_le {a c h2 B : R} (hc : 0 ≤ c) (hh : 0 ≤ h2) (ha : |a| ≤ B) :
    |a * c * h2| ≤ B * c * h2 := by
  rw [abs_mul, abs_mul, abs_of_nonneg hc, abs_of_nonneg hh]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right ha hc) hh

end QOU.MassTheory.A3PrecisionOrderSeparation
