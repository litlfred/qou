import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.Rat.Defs

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/

set_option autoImplicit false

/-!
# Angular velocity and moment of inertia on a graded ribbon (Conditional)

A framed braid word carries an additive total twist `T` (`FramedBraidWord.totalTwist_mul`)
and an additive step count `n` (word length). Over a commutative ring `R` (no division; inverses are
arguments with hypotheses) this file states the definitions the spinning-body picture needs and checks
which are extensive.

* `omega T ni = T ni`: twist per braid step, `ni` inverting the step count (a reading, Conditional).
* `Imom L n Ti = L n Ti`: moment of inertia as the response `L/ω = L n / T`, `Ti` inverting `T`.

Results: `T`, `n`, `L` add under composition, so `omega` is a mediant (intensive); `Imom` is NOT
additive and does not obey the series law in general (explicit rational witnesses).
Nothing here derives a mass; `L` is an input (e.g. a Casimir value).
-/

namespace QOU.Observations.RibbonInertiaDefinitions

variable {R : Type*} [CommRing R]

def omega (T ni : R) : R := T * ni

def Imom (L n Ti : R) : R := L * n * Ti

/-- `omega` times the step count recovers the twist, so `omega` is the mediant of the pieces. -/
theorem omega_mul_steps (T n ni : R) (h : n * ni = 1) : omega T ni * n = T := by
  unfold omega
  linear_combination T * h

theorem omega_compose (T₁ T₂ n₁ n₂ ni : R) (h : (n₁ + n₂) * ni = 1) :
    omega (T₁ + T₂) ni * (n₁ + n₂) = T₁ + T₂ :=
  omega_mul_steps _ _ _ h

/-- At a common angular velocity, `Imom` is additive in `L`. -/
theorem Imom_add_common (L₁ L₂ n Ti : R) :
    Imom L₁ n Ti + Imom L₂ n Ti = Imom (L₁ + L₂) n Ti := by
  unfold Imom; ring

/-- Negative witness: with `L, T, n` additive under composition, `Imom` is not additive.
(L,T,n) = (1,1,1) and (1,2,1) compose to (2,3,2): 4/3 against 1 + 1/2. -/
theorem Imom_not_additive :
    Imom ((1:ℚ) + 1) (1 + 1) (1 / 3) ≠ Imom 1 1 1 + Imom 1 1 (1 / 2) := by
  unfold Imom; norm_num

/-- Negative witness: the series law `I = I₁ I₂ s`, `s` inverting `I₁ + I₂`, also fails. -/
theorem Imom_not_series :
    Imom ((1:ℚ) + 1) (1 + 1) (1 / 3)
      ≠ Imom 1 1 1 * Imom 1 1 (1 / 2) * (2 / 3) := by
  unfold Imom; norm_num

end QOU.Observations.RibbonInertiaDefinitions
