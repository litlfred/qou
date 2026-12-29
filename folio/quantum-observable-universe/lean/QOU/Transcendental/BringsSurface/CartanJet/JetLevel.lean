import QOU.Transcendental.BringsSurface.CartanJet.JetIntegral
import QOU.Transcendental.BringsSurface.CartanOrderedProductLimit

/-!
# At jet level `n ≥ 1` the Cartan multiplicative integral around a closed path is trivial

Archimedean step: T3 tendsto_orderedProd_jet

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace KaehlerDifferential
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormOneClass A]

/-- **One jet level.** The ordered products of `f⁽ⁿ⁺¹⁾ dz · H` around a closed path on a curve
converge to `1`: the period of the jet differential is zero. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem tendsto_orderedProd_jet {B : Type*} [CommRing B] [Algebra ℂ B] {z : B}
    (hz : Submodule.span B {D ℂ B z} = ⊤) (δ : Derivation ℂ B B) (hδ : δ z = 1)
    (φ : ℝ → B →ₐ[ℂ] ℂ) (hφ : ∀ f, DifferentiableOn ℝ (fun r => φ r f) (Icc 0 1))
    (hloop : φ 0 = φ 1) {z' : ℝ → ℂ}
    (hz' : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (fun r => φ r z) (z' t) (Icc 0 1) t)
    (hc : ContinuousOn z' (Icc 0 1)) (H : A) (f : B) (n : ℕ) :
    Tendsto (eulerOrderedProd fun t => (φ t (δ^[n + 1] f) * z' t) • H) atTop (𝓝 1) := by
  have h := tendsto_orderedProd_cartan H (a := fun t => φ t (δ^[n + 1] f) * z' t)
    ((hφ (δ^[n + 1] f)).continuousOn.mul hc)
  rwa [integral_jet hz δ hδ φ hφ hz' hc f n, hloop, sub_self, zero_smul, exp_zero] at h

end QOU.Transcendental.BringsSurface
