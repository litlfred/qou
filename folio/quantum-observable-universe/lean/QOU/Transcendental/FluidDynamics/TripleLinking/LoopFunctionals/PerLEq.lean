import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs

/-!
# The linking numbers of a loop as additive functions: `perL_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `perL_eq`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma perL_eq {c : ℝ → S3} (h : c 1 = c 0) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : perL c t = c t := by
  rcases eq_or_lt_of_le ht.2 with rfl | h1
  · rw [perL, Int.fract_one, h]
  · rw [perL, Int.fract_eq_self.2 ⟨ht.1, h1⟩]

end QOU.TripleLinking
