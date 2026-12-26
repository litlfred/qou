import QOU.Transcendental.HyperbolicVolume.Straightening.GeodPtZero

set_option autoImplicit false

/-!
# Straightening of singular simplices: `geodPt_one`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `geodPt_one`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem geodPt_one (p q : H3) : geodPt p q 1 = q :=
  (rayPt_congr (by simp [geodV]) _ _ (causal_hyp q) (by rw [Q_hyp]; exact one_pos)).trans
    (rayPt_hyp q)

end QOU.HyperbolicVolume
