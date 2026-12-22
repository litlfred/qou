import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.AbelAuxEq

/-!
# `FiveTwoAbelFiveTerm`, step 9 of 16: `tendsto_log_mul_log_one_sub_zero`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `tendsto_log_mul_log_one_sub_zero`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

/-- `log x · log (1-x) → 0` as `x → 0⁺`. The corpus proves this at `x → 1⁻`; the
expression is invariant under `x ↦ 1 - x`, so it transports. -/
theorem tendsto_log_mul_log_one_sub_zero :
    Tendsto (fun x : ℝ => Real.log x * Real.log (1 - x)) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
  have htend : Tendsto (fun x : ℝ => 1 - x) (𝓝[>] (0 : ℝ)) (𝓝[<] (1 : ℝ)) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have hcont : Continuous (fun x : ℝ => 1 - x) := continuous_const.sub continuous_id
      simpa using (hcont.tendsto (0 : ℝ)).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx
      simp only [Set.mem_Iio]
      have : (0 : ℝ) < x := hx
      linarith
  have h := tendsto_log_mul_log_one_sub_nhdsWithin_lt_one.comp htend
  refine h.congr (fun x => ?_)
  simp only [Function.comp_apply, sub_sub_cancel]
  ring

end FiveTwoAbelFiveTerm
