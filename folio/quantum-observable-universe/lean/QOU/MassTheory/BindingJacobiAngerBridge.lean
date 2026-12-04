import QOU.Nuclear.ReebTowerJacobiAnger
import Mathlib.Tactic.LinearCombination

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# QOU.Mass.BindingJacobiAngerBridge — the algebraic Layer-1 ↔ Layer-2 bridge

Sibling PR #2795 left two recurrence layers for the binding prolongation `a_D^(n)`:
**Layer 1** (`BindingHyperbolicRecurrence`) the Laurent hyperbolic tower (depth-2 SL₂, `n ≤ 4`
fit), and **Layer 2** (`BindingQBesselKernel`) the super-exponential q-Bessel tower. This file
records the algebraic Jacobi–Anger conic bridge over any strict linear ordered field
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (zero transcendental imports):

* `binding_trace_ge_two`: `2 ≤ 2 * qCosh u` for every `u > 0`.
* `binding_discriminant_eq_four_sinh_sq`: `(2 * qCosh u) ^ 2 - 4 = 4 * qSinh u ^ 2` (`u ≠ 0`).
* `binding_discriminant_nonneg`: `0 ≤ (2 * qCosh u) ^ 2 - 4` (`u ≠ 0`).
* `binding_on_growth_hyperbola`: `qCosh u ^ 2 - qSinh u ^ 2 = 1` (`u ≠ 0`).
* `binding_trace_sq_eq_four_add_four_sinh_sq`: `(2 * qCosh u) ^ 2 = 4 + 4 * qSinh u ^ 2` (`u ≠ 0`).
-/

namespace QOU.Mass.BindingJacobiAngerBridge

open QOU.QBeta

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Binding trace lies in the `|τ| ≥ 2` confined regime** for every positive unit `u > 0`. -/
theorem binding_trace_ge_two {u : K} (hu : 0 < u) : 2 ≤ 2 * qCosh u := by
  have h := reeb_growth_one_le_cosh hu (isUnit_iff_ne_zero.mpr hu.ne')
    (isUnit_iff_ne_zero.mpr two_ne_zero)
  linarith

/-- **The binding transfer discriminant is `4 · qSinh(u)²`.** -/
theorem binding_discriminant_eq_four_sinh_sq {u : K} (hu : u ≠ 0) :
    (2 * qCosh u) ^ 2 - 4 = 4 * qSinh u ^ 2 := by
  linear_combination 4 * reeb_growth_hyperbola u (isUnit_iff_ne_zero.mpr hu)
    (isUnit_iff_ne_zero.mpr two_ne_zero)

/-- **Confinement: the binding discriminant is non-negative.** -/
theorem binding_discriminant_nonneg {u : K} (hu : u ≠ 0) :
    0 ≤ (2 * qCosh u) ^ 2 - 4 := by
  rw [binding_discriminant_eq_four_sinh_sq hu]
  positivity

/-- **The binding growth tower lives on the `I_ν` Laurent hyperbola:** `qCosh u ^ 2 - qSinh u ^ 2 = 1`. -/
theorem binding_on_growth_hyperbola {u : K} (hu : u ≠ 0) :
    qCosh u ^ 2 - qSinh u ^ 2 = 1 :=
  reeb_growth_hyperbola u (isUnit_iff_ne_zero.mpr hu) (isUnit_iff_ne_zero.mpr two_ne_zero)

/-- **Binding trace square decomposition (`qou-kyik`).** -/
theorem binding_trace_sq_eq_four_add_four_sinh_sq {u : K} (hu : u ≠ 0) :
    (2 * qCosh u) ^ 2 = 4 + 4 * qSinh u ^ 2 := by
  have h := binding_discriminant_eq_four_sinh_sq hu
  linarith

end QOU.Mass.BindingJacobiAngerBridge
