import QOU.Transcendental.HyperbolicVolume.Straightening.CombVertex

set_option autoImplicit false

/-!
# Straightening of singular simplices: `str_vertex`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `str_vertex`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

/-- `str σ` has the same vertices as `σ`. -/
theorem str_vertex (σ : C(Bary ι, H3)) (i : ι) : str σ (vertex i) = σ (vertex i) :=
  (rayPt_congr (comb_vertex _ i) (causal_comb _ _) (Q_comb_pos _ _) (causal_hyp _) (by rw [Q_hyp]; exact one_pos)).trans
    (rayPt_hyp _)

end Straight
end QOU.HyperbolicVolume
