import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `isUI_ui`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `isUI_ui`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma isUI_ui : IsUI ui := ⟨rfl, by
  have := normSq_coord ui
  simp only [ui] at this
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (by rw [ui, this]; norm_num)⟩

end QOU.TripleLinking
