import QOU.Transcendental.HyperbolicVolume.Approximation.CausalInVert

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `Q_inVert_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `Q_inVert_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

theorem Q_inVert_pos (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) (i : Fin 4) :
    0 < Q (inVert v ε i) := by
  rw [inVert, Q_add, Q_liftB]
  have hs : Q (ε • bary v) = ε ^ 2 * Q (bary v) := by
    simp only [Q_eq, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re,
      Complex.smul_im]; ring
  have := Bf_nonneg (causal_liftB (v i)) ((causal_bary v).smul hε.le)
  have := Q_bary_pos hv
  rw [hs]; nlinarith [sq_pos_of_pos hε]

end Exhaust
end QOU.HyperbolicVolume
