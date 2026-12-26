import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicSmooth.Defs

/-!
# Periodic extension of a smooth path that is constant near its ends: `isSmoothStep_riseA`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicSmooth`.

Archimedean step: T2 `isSmoothStep_riseA`

-- Ref: standard; used for [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open Set Real Filter Topology

namespace QOU.TripleLinking

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma isSmoothStep_riseA : IsSmoothStep riseA (1 / 6) (1 / 3) :=
  have h : ContDiff ℝ 1 riseA := smoothTransition.contDiff.comp ((contDiff_const.mul contDiff_id).sub contDiff_const)
  ⟨h.continuous, h, fun _ => smoothTransition.zero_of_nonpos (by linarith), fun _ => smoothTransition.one_of_one_le (by linarith)⟩

end QOU.TripleLinking
