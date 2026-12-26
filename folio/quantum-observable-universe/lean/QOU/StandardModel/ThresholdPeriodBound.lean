/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The unification period is bounded below, and the thresholds are outputs

One-loop running from a common inverse coupling `uU` through finitely many stages `s`, with slopes
`b₁ b₂ b₃` and logs `L s = ln(μ_high/μ_low)/2π`. No measured value enters; every quantity is an
arbitrary ring element. The common `uU` for all three couplings is a
premise. In a left-right stage `u1` is `(3/5) α_R⁻¹ + (2/5) α_BL⁻¹`, so there all four couplings meet at `uU`
and match continuously at `M_R`. An `SU(4)_C` stage is not covered.

* `colour_period_identity`: `3 α_EM⁻¹ - 8 α_s⁻¹ = Σ C_s L_s`, `C_s = 5 b₁ + 3 b₂ - 8 b₃`.
* `period_lower_bound`, `period_excluded`: if every `C_s ≤ K`, then `3 α_EM⁻¹ - 8 α_s⁻¹ ≤ K Σ L_s`,
  so a proposed total period `T` with `K T < 3 α_EM⁻¹ - 8 α_s⁻¹` is impossible.
* `sm_colour_slope`, `lr_colour_slope`: `C = 66 + N_H` for the Standard Model and
  `C = 44 + 2 N_Φ + 2 N_χ + 10 N_Δ` for the left-right model (cleared by `30`).
* `two_stage_thresholds_unique`: over a domain the three couplings fix both logs and `uU`
  when the slope determinant is nonzero.
* `intermediate_scale_free`: `α_EM` and `α_s` alone leave the intermediate log arbitrary.

-- Ref: [georgi-quinn-weinberg1974] Phys. Rev. Lett. 33 (1974) 451–454
-- Ref: [giveon-hall-sarid1991] Phys. Lett. B 271 (1991) 138–144
-/

set_option autoImplicit false

namespace QOU.StandardModel.ThresholdPeriodBound

open Finset

section Ring
variable {R : Type*} [CommRing R]

/-- The colour-electromagnetic combination sees only the slopes `5 b₁ + 3 b₂ - 8 b₃`. -/
theorem colour_period_identity {ι : Type*} (S : Finset ι) (uU uEM u1 u2 u3 : R)
    (b1 b2 b3 L : ι → R)
    (h1 : u1 = uU + ∑ s ∈ S, b1 s * L s) (h2 : u2 = uU + ∑ s ∈ S, b2 s * L s)
    (h3 : u3 = uU + ∑ s ∈ S, b3 s * L s) (hEM : 3 * uEM = 5 * u1 + 3 * u2) :
    3 * uEM - 8 * u3 = ∑ s ∈ S, (5 * b1 s + 3 * b2 s - 8 * b3 s) * L s := by
  have e : ∑ s ∈ S, (5 * b1 s + 3 * b2 s - 8 * b3 s) * L s =
      5 * ∑ s ∈ S, b1 s * L s + 3 * ∑ s ∈ S, b2 s * L s - 8 * ∑ s ∈ S, b3 s * L s := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun s _ => by ring
  rw [e, hEM, h1, h2, h3]; ring

/-- Standard Model, three generations, `N_H` doublets: `C = 66 + N_H`. -/
theorem sm_colour_slope (nH : R) :
    5 * (120 + 3 * nH) + 3 * (-100 + 5 * nH) - 8 * (-210) = 30 * (66 + nH) := by ring

/-- Left-right model, three generations: `C = 44 + 2 N_Φ + 2 N_χ + 10 N_Δ`. Here `N_χ` and `N_Δ` count
`D`-parity pairs (`χ_L + χ_R`, `Δ_L + Δ_R`). -/
theorem lr_colour_slope (p c d : R) :
    5 * (-12 + 6 * p + 9 * c + 48 * d) + 3 * (-100 + 10 * p + 5 * c + 20 * d) - 8 * (-210)
      = 30 * (44 + 2 * p + 2 * c + 10 * d) := by ring

/-- With `α_EM` and `α_s` given, every intermediate log `LR` extends to a solution, as soon as the
upper-stage colour slope is invertible. So these two couplings do not fix the intermediate scale. -/
theorem intermediate_scale_free (e1 e2 e3 f1 f2 f3 c uEM u3 LR : R)
    (hc : (5 * e1 + 3 * e2 - 8 * e3) * c = 1) :
    ∃ uU LU : R, u3 = uU + e3 * LU + f3 * LR ∧
      3 * uEM = 5 * (uU + e1 * LU + f1 * LR) + 3 * (uU + e2 * LU + f2 * LR) := by
  refine ⟨u3 - e3 * (c * (3 * uEM - 8 * u3 - (5 * f1 + 3 * f2 - 8 * f3) * LR)) - f3 * LR,
    c * (3 * uEM - 8 * u3 - (5 * f1 + 3 * f2 - 8 * f3) * LR), by ring, ?_⟩
  linear_combination (-(3 * uEM - 8 * u3 - (5 * f1 + 3 * f2 - 8 * f3) * LR)) * hc

/-- The three couplings fix `uU` and both logs when the slope determinant is nonzero. -/
theorem two_stage_thresholds_unique [IsDomain R] (e1 e2 e3 f1 f2 f3 uU LU LR uU' LU' LR' : R)
    (hdet : (e3 - e2) * (f2 - f1) - (e2 - e1) * (f3 - f2) ≠ 0)
    (h1 : uU + e1 * LU + f1 * LR = uU' + e1 * LU' + f1 * LR')
    (h2 : uU + e2 * LU + f2 * LR = uU' + e2 * LU' + f2 * LR')
    (h3 : uU + e3 * LU + f3 * LR = uU' + e3 * LU' + f3 * LR') :
    uU = uU' ∧ LU = LU' ∧ LR = LR' := by
  have hR : LR = LR' := by
    refine sub_eq_zero.mp ((mul_eq_zero.mp ?_).resolve_left hdet)
    linear_combination (e3 - e2) * (h2 - h1) - (e2 - e1) * (h3 - h2)
  have hU : LU = LU' := by
    refine sub_eq_zero.mp ((mul_eq_zero.mp ?_).resolve_left hdet)
    linear_combination (f2 - f1) * (h3 - h2) - (f3 - f2) * (h2 - h1)
  subst hR hU
  exact ⟨by linear_combination h1, rfl, rfl⟩

end Ring

section Ordered
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Every total period is at least `(3 α_EM⁻¹ - 8 α_s⁻¹)/K`, in cleared form. -/
theorem period_lower_bound {ι : Type*} (S : Finset ι) (uU uEM u1 u2 u3 K : R)
    (b1 b2 b3 L : ι → R)
    (h1 : u1 = uU + ∑ s ∈ S, b1 s * L s) (h2 : u2 = uU + ∑ s ∈ S, b2 s * L s)
    (h3 : u3 = uU + ∑ s ∈ S, b3 s * L s) (hEM : 3 * uEM = 5 * u1 + 3 * u2)
    (hL : ∀ s ∈ S, 0 ≤ L s) (hK : ∀ s ∈ S, 5 * b1 s + 3 * b2 s - 8 * b3 s ≤ K) :
    3 * uEM - 8 * u3 ≤ K * ∑ s ∈ S, L s := by
  rw [colour_period_identity S uU uEM u1 u2 u3 b1 b2 b3 L h1 h2 h3 hEM, mul_sum]
  exact sum_le_sum fun s hs => mul_le_mul_of_nonneg_right (hK s hs) (hL s hs)

/-- A period below the bound is the total period of no such chain of stages. -/
theorem period_excluded {ι : Type*} (S : Finset ι) (uU uEM u1 u2 u3 K T : R)
    (b1 b2 b3 L : ι → R)
    (h1 : u1 = uU + ∑ s ∈ S, b1 s * L s) (h2 : u2 = uU + ∑ s ∈ S, b2 s * L s)
    (h3 : u3 = uU + ∑ s ∈ S, b3 s * L s) (hEM : 3 * uEM = 5 * u1 + 3 * u2)
    (hL : ∀ s ∈ S, 0 ≤ L s) (hK : ∀ s ∈ S, 5 * b1 s + 3 * b2 s - 8 * b3 s ≤ K)
    (hT : K * T < 3 * uEM - 8 * u3) : ∑ s ∈ S, L s ≠ T := by
  rintro rfl
  exact absurd (period_lower_bound S uU uEM u1 u2 u3 K b1 b2 b3 L h1 h2 h3 hEM hL hK) (not_le.mpr hT)

end Ordered

end QOU.StandardModel.ThresholdPeriodBound
