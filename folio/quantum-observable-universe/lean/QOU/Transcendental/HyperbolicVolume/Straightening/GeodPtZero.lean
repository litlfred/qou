import QOU.Transcendental.HyperbolicVolume.Straightening.QGeodVPos

set_option autoImplicit false

/-!
# Straightening of singular simplices: `geodPt_zero`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `geodPt_zero`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-- The point at parameter `s` on the geodesic from `p` to `q`. -/
noncomputable def geodPt (p q : H3) (s : unitInterval) : H3 :=
  rayPt (geodV p q s) (causal_geodV p q s) (Q_geodV_pos p q s)

theorem geodPt_zero (p q : H3) : geodPt p q 0 = p :=
  (rayPt_congr (by simp [geodV]) _ _ (causal_hyp p) (by rw [Q_hyp]; exact one_pos)).trans
    (rayPt_hyp p)

end QOU.HyperbolicVolume
