/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.Basic

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `exists_factor`

Archimedean step: T3 `exists_factor`
-/

open Filter Topology

namespace RiemannSurfaceQuotient

/-- A holomorphic function with a derivative that is not zero, as a product. -/
theorem exists_factor {A : ℂ → ℂ} {a : ℂ} (hA : AnalyticAt ℂ A a) (h : deriv A a ≠ 0) :
    ∃ v : ℂ → ℂ, AnalyticAt ℂ v a ∧ v a ≠ 0 ∧ ∀ z, A z - A a = (z - a) * v z := by
  refine ⟨dslope A a, ?_, by rwa [dslope_same], fun z => ?_⟩
  · obtain ⟨p, hp⟩ := hA
    exact ⟨_, hp.has_fpower_series_dslope_fslope⟩
  · rw [← smul_eq_mul, sub_smul_dslope]

end RiemannSurfaceQuotient
