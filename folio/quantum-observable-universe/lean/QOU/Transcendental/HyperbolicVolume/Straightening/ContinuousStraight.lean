import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousComb

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_straight`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_straight`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]

theorem continuous_straight (v : ι → H3) : Continuous (straight v) :=
  continuous_coords_ptOf (continuous_comb v) (Q_comb_pos v)
    fun f => (pos_of_Q_pos (causal_comb v f) (Q_comb_pos v f)).2

end Straight
end QOU.HyperbolicVolume
