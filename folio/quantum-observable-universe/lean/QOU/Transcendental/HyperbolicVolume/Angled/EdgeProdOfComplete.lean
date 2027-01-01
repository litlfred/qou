import QOU.Core.AngledGluingAround
import QOU.Core.AngledGluingProduct
import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# The completeness equations contain the edge equations as products

A small curve around an edge is a closed normal curve, so the completeness equations say that the product of the parameters around the edge is `1`. Nothing
is assumed about the angles around the edge. Compare `edgeEquations_of_completenessEquations`, which has the sum `2π` of the angles as a hypothesis.

Archimedean step: T3 edgeProd_of_completenessEquations
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- **The product of the parameters around every edge is `1`**, if the parameters solve the completeness equations. -/
theorem edgeProd_of_completenessEquations {n : ℕ} {G : Gluing n} (h : G.WellFormed) {z : Fin n × Fin 3 → ℂ} (hz : ∀ x, z x ≠ 0)
    (hH : CompletenessEquations G z) {φ : Flag n} (hφ : φ.2.1 ≠ φ.2.2) : edgeProd G z φ = 1 := by
  obtain ⟨s, N, hs, hx⟩ := exists_curve_around h hφ
  have h1 := hH s N hs
  rw [hx, Complex.exp_neg, inv_eq_one, edgeSum, cycleSum_eq_sum_range, Complex.exp_sum] at h1
  rw [← h1, edgeProd]
  exact Finset.prod_congr rfl fun j _ => (Complex.exp_log (hz _)).symm

end QOU.HyperbolicVolume.Angled
