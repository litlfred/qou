import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.HasSumDk

/-!
# The median sum of the Type-6 series: `dk_small`

A step of `Type6Median`.

Archimedean step: T2 dk_small
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem dk_small (N : ℕ) {x : ℂ} (hx : ‖x‖ ≤ 1 / 2) : ‖dk N x‖ ≤ 4 * ‖x‖ ^ N := by
  have h1 := geomKer_small N hx
  have h2 := geomKer_small N (x := -x) (by rwa [norm_neg])
  rw [norm_neg] at h2
  calc _ ≤ _ := norm_sub_le _ _
    _ ≤ _ := by linarith

end QOU.MassTheory.McSpiritRolenModularResurgence
