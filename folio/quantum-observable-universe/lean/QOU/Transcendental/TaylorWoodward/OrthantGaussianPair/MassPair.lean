/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussianPair.MomentOne
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

set_option autoImplicit false

/-!
# The derivative of the Gaussian integral over the orthant, and its value in dimension two: `mass_pair`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ}

/-- **The integral over the quadrant.** -/
theorem mass_pair (l : ℝ) : 2 * Real.sinh l * mass (pair (Real.cosh l)) = l := by
  have U : ∀ t, Unital (pair (Real.cosh t)) := fun t => pair_unital (Real.cosh_pos t).le
  have D : ∀ t, HasDerivAt (fun t => 2 * Real.sinh t * mass (pair (Real.cosh t)) - t) 0 t := fun t => by
    have d := mass_deriv (C := fun t => pair (Real.cosh t)) (C' := fun t i j => if i = j then 0 else Real.sinh t) U
      (fun i j t => by
        by_cases e : i = j
        · simpa [pair, e] using hasDerivAt_const t (1 : ℝ)
        · simpa [pair, e] using Real.hasDerivAt_cosh t)
      (fun i j => by by_cases e : i = j <;> simp [e, continuous_const, Real.continuous_sinh]) t
    have k1 := parts_moment (U t) 0 0
    have k2 := parts_moment_diag (U t) 1
    have k3 := moment_one ((U t).drop 0)
    have m := (((Real.hasDerivAt_sinh t).const_mul 2).mul d).sub (hasDerivAt_id t)
    refine m.congr_deriv ?_
    have s01 : moment₂ (pair (Real.cosh t)) 1 0 = moment₂ (pair (Real.cosh t)) 0 1 := by
      unfold moment₂; exact integral_congr_ae (Eventually.of_forall fun s => by ring)
    simp only [Fin.sum_univ_two, pair, Fin.succAbove_zero, Fin.succ_zero_eq_one] at k1 k2 ⊢
    simp only [Fin.isValue, if_true, zero_ne_one, one_ne_zero, if_false, zero_mul, zero_add, add_zero] at k1 k2 ⊢
    have q := Real.cosh_sq t
    rw [Fin.sum_univ_two] at k1 k2
    simp only [Fin.isValue, if_true, zero_ne_one, one_ne_zero, if_false, one_mul] at k1 k2
    rw [s01]
    linear_combination (-2 * Real.cosh t) * k2 + 4 * moment₂ (pair (Real.cosh t)) 0 1 * q + 2 * k1 + k3
  have c : ∀ t, (fun t => 2 * Real.sinh t * mass (pair (Real.cosh t)) - t) t = 0 := fun t => by
    have := is_const_of_deriv_eq_zero (fun t => (D t).differentiableAt) (fun t => (D t).deriv) t 0
    exact this.trans (by simp)
  exact sub_eq_zero.1 (c l)

end

end MathlibExt.OrthantGaussian
