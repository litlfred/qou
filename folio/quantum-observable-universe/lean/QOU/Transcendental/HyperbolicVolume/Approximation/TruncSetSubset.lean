import QOU.Transcendental.HyperbolicVolume.Approximation.TruncSetMono

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `truncSet_subset`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `truncSet_subset`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

theorem truncSet_subset (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) :
    geodSimplex (Sum.inl ∘ truncPt hv hε) ⊆ idealTet v := by
  rw [truncSimplex_eq]
  rintro p ⟨μ, hμ, hp⟩
  refine ⟨fun i => μ i + ε * ∑ j, μ j, fun i => add_nonneg (hμ i)
    (mul_nonneg hε.le (Finset.sum_nonneg fun j _ => hμ j)), ?_⟩
  rw [hp]
  simp only [inVert, bary, smul_add, Finset.sum_add_distrib, smul_smul, add_smul,
    Finset.smul_sum]
  congr 1
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_smul, ← Finset.sum_mul, mul_comm]

end Exhaust
end QOU.HyperbolicVolume
