/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Topology.Algebra.Polynomial

/-!
# Residues along horizontal lines

Archimedean step: T3 `eq_zero_of_tendsto_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- a polynomial in `u⁻¹` that tends to `0` at `u = 0` is zero -/
theorem eq_zero_of_tendsto_inv {A : ℂ[X]} (h : Tendsto (fun u : ℂ => A.eval u⁻¹) (𝓝[≠] 0) (𝓝 0)) : A = 0 := by
  rcases lt_or_ge 0 A.degree with hd | hd
  · have h1 := A.tendsto_norm_atTop hd (l := 𝓝[≠] (0:ℂ)) (z := fun u => u⁻¹)
      (tendsto_norm_atTop_iff_cobounded.2 tendsto_inv₀_nhdsWithin_ne_zero)
    exact absurd h.norm (not_tendsto_nhds_of_tendsto_atTop h1 _)
  · rw [eq_C_of_degree_le_zero hd] at h ⊢
    simp only [eval_C] at h
    rw [tendsto_nhds_unique tendsto_const_nhds h, C_0]

end Complex.LineResidue
