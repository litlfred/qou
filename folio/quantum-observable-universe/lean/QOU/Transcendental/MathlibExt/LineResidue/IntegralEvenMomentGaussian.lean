/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Gamma

/-!
# Residues along horizontal lines

Archimedean step: T3 `integral_even_moment_gaussian`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- the even moments of a Gaussian -/
theorem integral_even_moment_gaussian (l : ℕ) {β : ℝ} (hβ : 0 < β) : Integrable (fun x : ℝ => x ^ (2 * l) * Real.exp (-β * x ^ 2)) ∧
    ∫ x : ℝ, x ^ (2 * l) * Real.exp (-β * x ^ 2) = Real.Gamma (l + 1 / 2) * β ^ (-((l : ℝ) + 1 / 2)) := by
  constructor
  · have := integrable_rpow_mul_exp_neg_mul_sq hβ (s := (2 * l : ℕ)) (by have : (0:ℝ) ≤ (2 * l : ℕ) := by positivity
                                                                         linarith)
    simpa only [Real.rpow_natCast] using this
  · have h1 : ∀ x : ℝ, x ^ (2 * l) * Real.exp (-β * x ^ 2) = |x| ^ (2 * l) * Real.exp (-β * |x| ^ 2) := fun x => by
      rw [sq_abs, pow_mul, pow_mul, sq_abs]
    rw [integral_congr_ae (Eventually.of_forall h1), integral_comp_abs (f := fun x : ℝ => x ^ (2 * l) * Real.exp (-β * x ^ 2))]
    have h2 := _root_.integral_rpow_mul_exp_neg_mul_rpow (p := 2) (q := (2 * l : ℕ)) (b := β) two_pos
      (by have : (0:ℝ) ≤ (2 * l : ℕ) := by positivity
          linarith) hβ
    have h3 : ∫ x in Ioi (0:ℝ), x ^ (2 * l) * Real.exp (-β * x ^ 2) = ∫ x in Ioi (0:ℝ), x ^ ((2 * l : ℕ) : ℝ) * Real.exp (-β * x ^ (2:ℝ)) :=
      setIntegral_congr_fun measurableSet_Ioi fun x _ => by simp only [Real.rpow_natCast, Real.rpow_two]
    have h4 : (((2 * l : ℕ) : ℝ) + 1) / 2 = l + 1 / 2 := by push_cast; ring
    rw [h3, h2, neg_div, h4]; ring

end Complex.LineResidue
