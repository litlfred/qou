import QOU.Transcendental.HyperbolicVolume.Straightening.QCombPos

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_comb`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_comb`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]

/-- The straight simplex on the vertices `v`: `f ↦` the point on the ray of `Σ fᵢ hypVec vᵢ`. -/
noncomputable def straight (v : ι → H3) (f : Bary ι) : H3 :=
  rayPt (comb v f) (causal_comb v f) (Q_comb_pos v f)

theorem continuous_comb (v : ι → H3) : Continuous (comb v) := by
  unfold comb
  refine continuous_finset_sum _ fun i _ => ?_
  exact (NNReal.continuous_coe.comp ((continuous_apply i).comp continuous_subtype_val)).smul
    continuous_const

end Straight
end QOU.HyperbolicVolume
