import QOU.Transcendental.HyperbolicVolume.Moebius

/-!
# `SL₂(ℂ)` acts on `H³` by isometries
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- `SL₂(ℂ)` acts on `H³`. -/
instance instMulActionSL2 : MulAction SL2 H3 where
  smul := smulH
  one_smul := smulH_one
  mul_smul := smulH_mul

instance : IsIsometricSMul SL2 H3 := ⟨fun g => Isometry.of_dist_eq (dist_smulH g)⟩

end QOU.HyperbolicVolume
