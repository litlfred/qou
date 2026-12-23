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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.KappaEq
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `borelClause`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- clause 2 for these coefficients -/
theorem borelClause (X : SeifertWRTData) {a : ℕ → ℂ} (ha : ∀ᶠ w in 𝓝 (0:ℂ), HasSum (fun l => a l * w ^ (2 * l)) (Phi X.p w)) :
    X.BorelClause (zeroCoeff X.P a) := by
  have hP : (0 : ℝ) < X.P := by
    exact_mod_cast Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.2 fun j _ => by have := X.two_le j; omega)
  have hπP : 0 < π * X.P := mul_pos Real.pi_pos hP
  have h1 : ((√(π * X.P) : ℝ) : ℂ) ^ 2 = π * X.P := by
    rw [← ofReal_pow, Real.sq_sqrt hπP.le]; push_cast; rfl
  have ht : Tendsto (fun s : ℂ => X.κ * s) (𝓝 0) (𝓝 0) := by simpa using (by fun_prop : Continuous fun s : ℂ => X.κ * s).tendsto 0
  obtain ⟨r, hr, h⟩ := Metric.eventually_nhds_iff.1 (ht.eventually ha)
  refine ⟨r, hr, fun s _ hs => ?_⟩
  have h2 := (h (y := s) (by simpa using hs)).mul_left (X.κ / (π * I))
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  have e : X.κ / (π * I) * Phi X.p (X.κ * s) = X.κ / (4 * π * I) * (∏ j, sinh (X.κ * s / X.p j)) / sinh (X.κ * s) ^ (X.n - 2) := by
    rw [Phi, div_eq_mul_inv _ (sinh (X.κ * s) ^ (X.n - 2))]
    have hI := I_ne_zero
    field_simp
  rw [← e]
  refine h2.congr_fun fun l => ?_
  have hG : Gamma ((l : ℂ) + 1 / 2) = ((Real.Gamma (l + 1 / 2) : ℝ) : ℂ) := by rw [← Gamma_ofReal]; push_cast; rfl
  have hG0 : ((Real.Gamma (l + 1 / 2) : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.2 (Real.Gamma_pos_of_pos (by positivity)).ne'
  have h3 : ((π * X.P : ℝ)⁻¹) ^ (-((l : ℝ) + 1 / 2)) = (π * X.P) ^ l * √(π * X.P) := by
    rw [Real.rpow_neg (inv_pos.2 hπP).le, Real.inv_rpow hπP.le, inv_inv, Real.rpow_add hπP, Real.rpow_natCast, Real.sqrt_eq_rpow]
  have h4 : X.κ ^ (2 * l) = (1 + I) ^ (2 * l) * (π * X.P) ^ l := by rw [kappa_eq, mul_pow, pow_mul ((√(π * X.P) : ℝ) : ℂ), h1]
  rw [hG, zeroCoeff, h3, mul_pow X.κ s, h4, kappa_eq, ofReal_mul]
  generalize ((Real.Gamma (l + 1 / 2) : ℝ) : ℂ) = G at hG0 ⊢
  push_cast
  field_simp

end QOU.Mass.AndersenMistegard
