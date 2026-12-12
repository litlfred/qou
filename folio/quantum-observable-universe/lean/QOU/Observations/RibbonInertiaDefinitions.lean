import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/

set_option autoImplicit false

/-!
# Angular velocity and moment of inertia on a graded ribbon (Conditional)

A framed braid word carries an additive total twist `T` (`FramedBraidWord.totalTwist_mul`)
and an additive step count `n` (word length). This file states, over a generic field, the
definitions the spinning-body picture needs and checks which of them are extensive.

* `omega T n = T / n`: twist per braid step (a reading, Conditional).
* `Imom L T n = L / omega T n`: moment of inertia as response, for an angular momentum `L`.

Results: `T`, `n`, `L` add under composition, so `omega` is a mediant (intensive); `Imom` is NOT
additive and does not obey the series law in general (explicit rational witness).
Nothing here is a derivation of a mass; `L` is an input (e.g. a Casimir value).
-/

namespace QOU.Observations.RibbonInertiaDefinitions

variable {K : Type*} [Field K]

/-- Twist per braid step. -/
def omega (T n : K) : K := T / n

/-- Moment of inertia as the response `L / ω`. -/
def Imom (L T n : K) : K := L / omega T n

theorem omega_compose (T₁ T₂ n₁ n₂ : K) (h₁ : n₁ ≠ 0) (h₂ : n₂ ≠ 0) (h : n₁ + n₂ ≠ 0) :
    omega (T₁ + T₂) (n₁ + n₂) * (n₁ + n₂) = omega T₁ n₁ * n₁ + omega T₂ n₂ * n₂ := by
  unfold omega
  field_simp

theorem Imom_eq (L T n : K) : Imom L T n = L * n / T := by
  unfold Imom omega
  by_cases hT : T = 0 <;> by_cases hn : n = 0 <;> simp [hT, hn, div_div_eq_mul_div]

/-- At a common angular velocity, `Imom` is additive in `L`. -/
theorem Imom_add_common_rate (L₁ L₂ ω : K) (hω : ω ≠ 0) :
    L₁ / ω + L₂ / ω = (L₁ + L₂) / ω := by
  field_simp

/-- Negative witness: with all of `L, T, n` additive under composition, `Imom` is not additive. -/
theorem Imom_not_additive :
    Imom ((1:ℚ) + 1) (1 + 2) (1 + 1) ≠ Imom 1 1 1 + Imom 1 2 1 := by
  simp only [Imom_eq]; norm_num

/-- Negative witness: reciprocal series law `1/I = 1/I₁ + 1/I₂` also fails. -/
theorem Imom_not_series :
    1 / Imom ((1:ℚ) + 1) (1 + 2) (1 + 1) ≠ 1 / Imom 1 1 1 + 1 / Imom 1 2 1 := by
  simp only [Imom_eq]; norm_num

end QOU.Observations.RibbonInertiaDefinitions
