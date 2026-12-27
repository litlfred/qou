import QOU.Transcendental.BringsSurface.CartanJet.CommutingLimit
import QOU.Transcendental.BringsSurface.CartanJet.JetIntegral

/-!
# The multiplicative integral of the prolonged Cartan connection

The connection `f dz` prolonged to jets of order `N` is `∑ₖ f⁽ᵏ⁾ dz · E k`, with `k ≤ N` and the
directions `E k` commuting; in the algebra of `N`-jets `E k` is `εᵏ/k! · H`. Around a closed path
only the term `k = 0` survives, and the multiplicative integral is `exp ((∮ f dz) E 0)`, the one of
the connection that was prolonged.

Archimedean step: T3 tendsto_orderedProd_jets

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace KaehlerDifferential
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormOneClass A]

/-- **All jet levels at once.** -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem tendsto_orderedProd_jets {B : Type*} [CommRing B] [Algebra ℂ B] {z : B}
    (hz : Submodule.span B {D ℂ B z} = ⊤) (δ : Derivation ℂ B B) (hδ : δ z = 1)
    (φ : ℝ → B →ₐ[ℂ] ℂ) (hφ : ∀ f, DifferentiableOn ℝ (fun r => φ r f) (Icc 0 1))
    (hloop : φ 0 = φ 1) {z' : ℝ → ℂ}
    (hz' : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (fun r => φ r z) (z' t) (Icc 0 1) t)
    (hc : ContinuousOn z' (Icc 0 1)) (N : ℕ) (E : ℕ → A)
    (hE : ∀ i ≤ N, ∀ j ≤ N, Commute (E i) (E j)) (f : B) :
    Tendsto (eulerOrderedProd fun t =>
        ∑ k ∈ Finset.range (N + 1), (φ t (δ^[k] f) * z' t) • E k) atTop
      (𝓝 (exp ℂ ((∫ t in (0 : ℝ)..1, φ t f * z' t) • E 0))) := by
  have h := tendsto_orderedProd_commuting (Finset.range (N + 1)) E
    (fun i hi j hj => hE i (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)) j
      (Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)))
    (a := fun k t => φ t (δ^[k] f) * z' t) fun k _ => (hφ _).continuousOn.mul hc
  rw [Finset.sum_range_succ', Finset.sum_eq_zero fun k _ => ?_, zero_add] at h
  · exact h
  · rw [integral_jet hz δ hδ φ hφ hz' hc f k, hloop, sub_self, zero_smul]

end QOU.Transcendental.BringsSurface
