import QOU.Transcendental.HyperbolicVolume.Straightening.GeodPtSelf

set_option autoImplicit false

/-!
# Straightening of singular simplices: `geodPt_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `geodPt_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-- Isometries map geodesics to geodesics, at the same parameter. -/
theorem geodPt_smulH (g : SL2) (p q : H3) (s : unitInterval) :
    geodPt (smulH g p) (smulH g q) s = smulH g (geodPt p q s) := by
  rw [geodPt, geodPt, smulH_rayPt]
  refine rayPt_congr ?_ _ _ _ _
  simp only [geodV, hyp_smulH, hermAct_add, hermAct_smul]

end QOU.HyperbolicVolume
