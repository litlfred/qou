import QOU.Transcendental.HyperbolicVolume.Cusped.Horofunction

/-!
# Horofunctions and isometries

Archimedean step: T3 horo_smulH
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- An isometry moves the horoball with the null vector. -/
theorem horo_smulH (g : SL2) (u : ℝ × ℂ × ℝ) (y : H3) :
    horo (hermAct (ent g) u) (smulH g y) = horo u y := by
  rw [horo, horo, hyp_smulH, Bf_hermAct]

end QOU.HyperbolicVolume
