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
records the algebraic Jacobi–Anger conic bridge over any strict ordered commutative ring
`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` with `u` and `2` units (zero transcendental
imports; §7c):

* `binding_trace_ge_two`: `2 ≤ 2 * qCosh u` for every positive unit `u` (`2` a unit).
* `binding_discriminant_eq_four_sinh_sq`: `(2 * qCosh u) ^ 2 - 4 = 4 * qSinh u ^ 2` (`u`, `2` units).
* `binding_discriminant_nonneg`: `0 ≤ (2 * qCosh u) ^ 2 - 4` (`u`, `2` units).
* `binding_on_growth_hyperbola`: `qCosh u ^ 2 - qSinh u ^ 2 = 1` (`u`, `2` units).
* `binding_trace_sq_eq_four_add_four_sinh_sq`: `(2 * qCosh u) ^ 2 = 4 + 4 * qSinh u ^ 2` (`u`, `2` units).
-/

namespace QOU.Mass.BindingJacobiAngerBridge

open QOU.QBeta

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Binding trace lies in the `|τ| ≥ 2` confined regime** for every positive unit `u > 0`
(`2` a unit; over an ordered field both unit hypotheses are automatic). -/
theorem binding_trace_ge_two {u : K} (hu : 0 < u) (hu' : IsUnit u) (h2 : IsUnit (2 : K)) :
    2 ≤ 2 * qCosh u := by
  have h := reeb_growth_one_le_cosh hu hu' h2
  linarith

/-- **The binding transfer discriminant is `4 · qSinh(u)²`.** -/
theorem binding_discriminant_eq_four_sinh_sq {u : K} (hu : IsUnit u) (h2 : IsUnit (2 : K)) :
    (2 * qCosh u) ^ 2 - 4 = 4 * qSinh u ^ 2 := by
  linear_combination 4 * reeb_growth_hyperbola u hu h2

/-- **Confinement: the binding discriminant is non-negative.** -/
theorem binding_discriminant_nonneg {u : K} (hu : IsUnit u) (h2 : IsUnit (2 : K)) :
    0 ≤ (2 * qCosh u) ^ 2 - 4 := by
  rw [binding_discriminant_eq_four_sinh_sq hu h2]
  positivity

/-- **The binding growth tower lives on the `I_ν` Laurent hyperbola:** `qCosh u ^ 2 - qSinh u ^ 2 = 1`. -/
theorem binding_on_growth_hyperbola {u : K} (hu : IsUnit u) (h2 : IsUnit (2 : K)) :
    qCosh u ^ 2 - qSinh u ^ 2 = 1 :=
  reeb_growth_hyperbola u hu h2

/-- **Binding trace square decomposition (`qou-kyik`).** -/
theorem binding_trace_sq_eq_four_add_four_sinh_sq {u : K} (hu : IsUnit u) (h2 : IsUnit (2 : K)) :
    (2 * qCosh u) ^ 2 = 4 + 4 * qSinh u ^ 2 := by
  have h := binding_discriminant_eq_four_sinh_sq hu h2
  linarith

end QOU.Mass.BindingJacobiAngerBridge
