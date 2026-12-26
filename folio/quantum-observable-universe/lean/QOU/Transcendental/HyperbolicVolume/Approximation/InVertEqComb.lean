import QOU.Transcendental.HyperbolicVolume.Approximation.TruncSimplexEq

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `inVert_eq_comb`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `inVert_eq_comb`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

/-- Moving in from `ε` to `ε' ≤ ε`: `N_j + ε O = (N_j + ε' O) + d Σᵢ (Nᵢ + ε' O)`. -/
theorem inVert_eq_comb {ε ε' : ℝ} (hε' : 0 ≤ ε') (j : Fin 4) :
    inVert v ε j = inVert v ε' j + ((ε - ε') / (1 + 4 * ε')) • ∑ i, inVert v ε' i := by
  have hd : (1 + 4 * ε') ≠ 0 := by linarith
  have hs : ∑ i, inVert v ε' i = (1 + 4 * ε') • bary v := by
    simp only [inVert, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin]
    rw [show (∑ i, liftB (v i)) = bary v from rfl]
    rw [← Nat.cast_smul_eq_nsmul ℝ, smul_smul, add_smul, one_smul]; push_cast; ring_nf
  rw [hs, smul_smul, div_mul_cancel₀ _ hd]
  simp only [inVert]; module

end Exhaust
end QOU.HyperbolicVolume
