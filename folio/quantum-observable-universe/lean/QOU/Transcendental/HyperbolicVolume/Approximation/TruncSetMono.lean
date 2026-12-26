import QOU.Transcendental.HyperbolicVolume.Approximation.InVertEqComb

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `truncSet_mono`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `truncSet_mono`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

theorem truncSet_mono (hv : Function.Injective v) {ε ε' : ℝ} (hε : 0 < ε) (hε' : 0 < ε')
    (h : ε' ≤ ε) : geodSimplex (Sum.inl ∘ truncPt hv hε) ⊆ geodSimplex (Sum.inl ∘ truncPt hv hε') := by
  rw [truncSimplex_eq, truncSimplex_eq]
  rintro p ⟨μ, hμ, hp⟩
  set d := (ε - ε') / (1 + 4 * ε')
  have hd : 0 ≤ d := div_nonneg (by linarith) (by linarith)
  refine ⟨fun i => μ i + d * ∑ j, μ j, fun i => add_nonneg (hμ i)
    (mul_nonneg hd (Finset.sum_nonneg fun j _ => hμ j)), ?_⟩
  rw [hp]
  simp only [inVert_eq_comb (ε := ε) hε'.le, smul_add, Finset.sum_add_distrib, smul_smul,
    add_smul, Finset.smul_sum]
  congr 1
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_smul, ← Finset.sum_mul, mul_comm]

end Exhaust
end QOU.HyperbolicVolume
