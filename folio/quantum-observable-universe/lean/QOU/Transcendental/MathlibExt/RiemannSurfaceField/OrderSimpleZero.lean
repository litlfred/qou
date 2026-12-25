/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsCurveOn
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Analytic.IsolatedZeros

set_option autoImplicit false

/-!
# Embeddings in a projective space: `order_simple_zero`

Archimedean step: T3 `order_simple_zero`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*}

/-- A holomorphic embedding of `X` in a projective space, given near each point `p` by holomorphic homogeneous coordinates `F p`.
The point `x` goes to the point with homogeneous coordinates `F x x`; `scale` says that the lifts define one map; `immersion` says
that at each point some quotient of two coordinates is a local coordinate of `X`; `inj` says that the map is injective. -/
structure IsEmbedding (F : X → X → ι → ℂ) : Prop where
  holo : ∀ p i, AnalyticAt ℂ (coordFun p fun x => F p x i) (chartAt ℂ p p)
  scale : ∀ p, ∀ᶠ x in 𝓝 p, ∃ c : ℂ, c ≠ 0 ∧ F p x = c • F x x
  immersion : ∀ p, ∃ i j, F p p j ≠ 0 ∧ deriv (coordFun p fun x => F p x i) (chartAt ℂ p p) * F p p j -
    F p p i * deriv (coordFun p fun x => F p x j) (chartAt ℂ p p) ≠ 0
  inj : ∀ p q (c : ℂ), F p p = c • F q q → p = q

/-- The quotient of two homogeneous coordinates. -/
noncomputable def ratio (F : X → X → ι → ℂ) (i j : ι) (x : X) : ℂ := F x x i / F x x j

/-- A simple zero of an analytic function has order `1`. -/
theorem order_simple_zero {f : ℂ → ℂ} {z : ℂ} (hf : AnalyticAt ℂ f z) (h0 : f z = 0) (hd : deriv f z ≠ 0) :
    meromorphicOrderAt f z = 1 := by
  obtain ⟨q, hq⟩ := hf
  refine (meromorphicOrderAt_eq_int_iff (n := 1) ⟨0, by simpa using hq.analyticAt⟩).2
    ⟨dslope f z, hq.has_fpower_series_dslope_fslope.analyticAt, by rwa [dslope_same], .of_forall fun w => ?_⟩
  rw [zpow_one, sub_smul_dslope, h0, sub_zero]

end RiemannSurfaceField
