import QOU.Transcendental.HyperbolicVolume.Straightening.HypC

set_option autoImplicit false

/-!
# Straightening of singular simplices: `hyp_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `hyp_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-- An isometry acts linearly on hyperboloid vectors. -/
theorem hyp_smulH (g : SL2) (p : H3) : hypVec (smulH g p) = hermAct (ent g) (hypVec p) := by
  obtain ⟨r, hr, h⟩ := liftH_smulH g p
  rw [hypVec, h, t_smulH g p hr h, hypVec, hermAct_smul, smul_smul]
  congr 1; have := p.pos; field_simp

end QOU.HyperbolicVolume
