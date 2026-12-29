import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.TendstoLogMulLogOneSubZero
import QOU.Transcendental.MathlibExt.DilogReflection.TendstoLiTwoNhdsZero

/-!
# `FiveTwoAbelFiveTerm`, step 10 of 16: `tendsto_rogersL_zero`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `tendsto_rogersL_zero`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

theorem tendsto_rogersL_zero : Tendsto rogersL (𝓝[>] (0 : ℝ)) (𝓝 0) := by
  have h1 : Tendsto LiTwo (𝓝[>] (0 : ℝ)) (𝓝 0) :=
    tendsto_LiTwo_nhds_zero.mono_left nhdsWithin_le_nhds
  have h2 := tendsto_log_mul_log_one_sub_zero.div_const 2
  have h3 := h1.add (by simpa using h2)
  rw [zero_add] at h3
  exact h3

end FiveTwoAbelFiveTerm
