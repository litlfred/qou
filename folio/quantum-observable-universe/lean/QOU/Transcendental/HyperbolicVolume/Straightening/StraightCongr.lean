import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousStraight

set_option autoImplicit false

/-!
# Straightening of singular simplices: `straight_congr`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `straight_congr`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]

theorem straight_congr {κ : Type*} [Fintype κ] {v : ι → H3} {w : κ → H3} {f : Bary ι}
    {g : Bary κ} (h : comb v f = comb w g) :
    straight v f = straight w g :=
  rayPt_congr h (causal_comb v f) (Q_comb_pos v f) (causal_comb w g) (Q_comb_pos w g)

end Straight
end QOU.HyperbolicVolume
