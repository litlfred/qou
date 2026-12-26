import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `isUI_sphPt`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `isUI_sphPt`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma isUI_sphPt (A φ : ℝ) : IsUI (sphPt A φ) := ⟨rfl, by
  have := normSq_coord (sphPt A φ)
  refine (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (this.trans ?_)
  simp only [sphPt]
  linear_combination sin A ^ 2 * cos_sq_add_sin_sq φ + cos_sq_add_sin_sq A⟩

end QOU.TripleLinking
