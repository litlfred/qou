import QOU.Transcendental.HyperbolicVolume.Straightening.GeodPtOne

set_option autoImplicit false

/-!
# Straightening of singular simplices: `geodPt_self`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `geodPt_self`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem geodPt_self (p : H3) (s : unitInterval) : geodPt p p s = p := by
  refine (rayPt_congr (Y' := hypVec p) (by simp only [geodV]; rw [← add_smul]; simp) _ _
    (causal_hyp p) (by rw [Q_hyp]; exact one_pos)).trans (rayPt_hyp p)

end QOU.HyperbolicVolume
