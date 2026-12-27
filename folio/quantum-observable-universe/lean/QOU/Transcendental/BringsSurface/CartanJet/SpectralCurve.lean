import QOU.Transcendental.BringsSurface.CartanJet.JetTower
import QOU.Transcendental.BringsSurface.CartanJet.PlaneCurvePath

/-!
# The prolonged Seiberg–Witten connection around a closed path on a spectral curve

For any plane curve `P(X, z) = 0`, in particular the colour cubic
`QOU.BringsSurface.colourCubicPoly` of `prop:color-elliptic`, and any closed path on it that avoids
the branch points `∂P/∂X = 0`, the Cartan connection `X dz · H`
prolonged by the classical jets `X⁽ᵏ⁾ = dᵏX/dzᵏ` has the multiplicative integral
`exp ((∮ X dz) E₀)`: the jet levels `k ≥ 1` do not contribute. This is Step 4 of
`conj:mi-sw-abelianisation` along a path, granted the Cartan hypothesis, which is not derived.

Archimedean step: T3 tendsto_orderedProd_spectral

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace Polynomial MathlibExt.CurveDifferential
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormOneClass A]

/-- **The prolonged connection on a spectral curve.** The jets are `X⁽ᵏ⁾ = φ t (δᵏ X)`, where `δ` is
the derivation `d/dz` of the curve, which exists and is unique
(`PlaneCurve.existsUnique_d_dz`). -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem tendsto_orderedProd_spectral (P : ℂ[X][X]) {z x z' : ℝ → ℂ}
    (hz : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt z (z' t) (Icc 0 1) t)
    (hc : ContinuousOn z' (Icc 0 1)) (hx : DifferentiableOn ℝ x (Icc 0 1))
    (hz1 : z 0 = z 1) (hx1 : x 0 = x 1)
    (h0 : ∀ t ∈ Icc (0 : ℝ) 1, P.evalEval (z t) (x t) = 0)
    (h1 : ∀ t ∈ Icc (0 : ℝ) 1, (derivative P).evalEval (z t) (x t) ≠ 0)
    (δ : Derivation ℂ (PlaneCurve P) (PlaneCurve P)) (hδ : δ (PlaneCurve.z P) = 1) :
    ∃ φ : ℝ → PlaneCurve P →ₐ[ℂ] ℂ,
      (∀ t ∈ Icc (0 : ℝ) 1, φ t (PlaneCurve.z P) = z t ∧ φ t (PlaneCurve.x P) = x t) ∧
      ∀ (N : ℕ) (E : ℕ → A), (∀ i ≤ N, ∀ j ≤ N, Commute (E i) (E j)) →
        Tendsto (eulerOrderedProd fun t =>
            ∑ k ∈ Finset.range (N + 1), (φ t (δ^[k] (PlaneCurve.x P)) * z' t) • E k) atTop
          (𝓝 (exp ℂ ((∫ t in (0 : ℝ)..1, x t * z' t) • E 0))) := by
  obtain ⟨φ, hφ, hloop, hd⟩ :=
    exists_path P (fun t ht => (hz t ht).differentiableWithinAt) hx hz1 hx1 h0 h1
  refine ⟨φ, hφ, fun N E hE => ?_⟩
  have h := tendsto_orderedProd_jets (PlaneCurve.span_D_z P) δ hδ φ hd hloop
    (fun t ht => (hz t ht).congr (fun s hs => (hφ s hs).1) (hφ t ht).1) hc N E hE
    (PlaneCurve.x P)
  rwa [intervalIntegral.integral_congr (g := fun t => x t * z' t) fun t ht => by
    simp only [(hφ t (by rwa [uIcc_of_le zero_le_one] at ht)).2]] at h

end QOU.Transcendental.BringsSurface
