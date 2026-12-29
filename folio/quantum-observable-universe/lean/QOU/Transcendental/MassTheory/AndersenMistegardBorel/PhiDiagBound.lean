/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.Topology.Algebra.Polynomial
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiDiagContinuous
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.NormSinhLe
import QOU.Transcendental.MathlibExt.LineResidue.OneLeNormSinh

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `Phi_diag_bound`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- `Φ` grows at most exponentially along the diagonal. -/
theorem Phi_diag_bound (hn : 3 ≤ n) (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) :
    ∃ C, ∀ x : ℝ, ‖Phi p ((1 + I) * x)‖ ≤ C * Real.exp (n * |x|) := by
  obtain ⟨M, hM⟩ := (isCompact_Icc (a := (-1:ℝ)) (b := 1)).exists_bound_of_continuousOn (Phi_diag_continuous hn p).continuousOn
  refine ⟨|M| + 1, fun x => ?_⟩
  have he : 1 ≤ Real.exp (n * |x|) := Real.one_le_exp (by positivity)
  rcases le_or_gt |x| 1 with h | h
  · calc _ ≤ |M| := (hM x (abs_le.1 h)).trans (le_abs_self M)
      _ ≤ (|M| + 1) * 1 := by linarith
      _ ≤ _ := by gcongr
  · have hre : ((1 + I) * (x : ℂ)).re = x := by simp
    rw [Phi, norm_mul, norm_mul, norm_inv, norm_pow, norm_prod]
    have h3 : ∏ j, ‖sinh ((1 + I) * x / p j)‖ ≤ Real.exp (n * |x|) := by
      refine (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (g := fun _ => Real.exp |x|) fun j _ => (norm_sinh_le _).trans
        (Real.exp_le_exp.2 ?_)).trans (by rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← Real.exp_nat_mul])
      have hpj : (1 : ℝ) ≤ p j := by exact_mod_cast Nat.pos_of_ne_zero (hp j)
      rw [div_natCast_re, abs_div, abs_of_nonneg (by linarith : (0:ℝ) ≤ p j), hre]
      exact div_le_self (abs_nonneg _) hpj
    have h4 : (‖sinh ((1 + I) * x)‖ ^ (n - 2))⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (one_le_pow₀ (one_le_norm_sinh (by rw [hre]; exact h.le)))
    have h5 : ‖(1 / 4 : ℂ)‖ ≤ 1 := by norm_num
    calc _ ≤ 1 * Real.exp (n * |x|) * 1 := by gcongr
      _ ≤ _ := by nlinarith [abs_nonneg M]

end QOU.Mass.AndersenMistegard
