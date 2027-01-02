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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.PhasesIndependent

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `polys_unique`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- the polynomials `Z_θ` are determined by clause 1 when the values `θ` are rational with a common denominator `M` -/
theorem polys_unique (X : SeifertWRTData) {M : ℕ} (hM : 0 < M) (hθ : ∀ θ ∈ X.csStar, exp (2 * π * I * θ) ^ M = 1)
    {Z Z' : X.csStar → ℂ[X]} {c c' : ℕ → ℂ} (h : X.HasAsymptoticExpansion Z c)
    (h' : X.HasAsymptoticExpansion Z' c') : Z = Z' := by
  have h1 := (h' 0).sub (h 0)
  have hz : Tendsto (fun k : ℕ => (k : ℝ) ^ (-(((0 : ℕ) : ℝ) + 1 / 2))) atTop (𝓝 0) := by
    simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using (tendsto_rpow_neg_atTop (y := 1 / 2) (by norm_num)).comp tendsto_natCast_atTop_atTop
  have h3 := h1.trans_tendsto hz
  have h4 := phases_independent (Finset.univ : Finset X.csStar) (z := fun θ => exp (2 * π * I * θ)) (M := M)
    (D := fun θ => Z θ - Z' θ) ?_ hM (fun θ _ => hθ θ θ.2) (h3.congr fun k => ?_)
  · funext θ; exact sub_eq_zero.1 (h4 θ (Finset.mem_univ _))
  · intro θ _ θ' _ he
    obtain ⟨k, hk⟩ := exp_eq_exp_iff_exists_int.1 he
    refine Subtype.ext (X.csStar_distinct θ θ.2 θ' θ'.2 ⟨k, ?_⟩)
    exact mul_left_cancel₀ two_pi_I_ne_zero (by linear_combination hk)
  · simp only [Finset.range_zero, Finset.sum_empty, sub_zero, eval_sub, mul_sub, Finset.sum_sub_distrib]
    have e : ∀ θ : X.csStar, exp (2 * π * I * θ) ^ k = exp (2 * π * I * k * θ) := fun θ => by rw [← exp_nat_mul]; congr 1; ring
    simp only [e]; ring

end QOU.Mass.AndersenMistegard
