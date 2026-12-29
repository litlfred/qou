import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtReflectionAux
import QOU.Transcendental.MathlibExt.DilogReflection
import QOU.Transcendental.MathlibExt.DilogReflection.TendstoLiTwoNhdsZero

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `tendsto_LiTwo_one_sub_nhdsWithin_lt_one`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- Boundary limit `Li₂(1-x) → 0` as `x → 1⁻` (continuity at 0 ∘ `x ↦ 1-x`). -/
theorem tendsto_LiTwo_one_sub_nhdsWithin_lt_one :
    Tendsto (fun x => LiTwo (1 - x)) (𝓝[<] (1 : ℝ)) (𝓝 0) := by
  have hinner : Tendsto (fun x : ℝ => 1 - x) (𝓝[<] (1 : ℝ)) (𝓝 0) := by
    have h : Tendsto (fun x : ℝ => 1 - x) (𝓝 (1 : ℝ)) (𝓝 0) := by
      have hcont : Continuous (fun x : ℝ => 1 - x) := continuous_const.sub continuous_id
      simpa using hcont.tendsto (1 : ℝ)
    exact h.mono_left nhdsWithin_le_nhds
  exact tendsto_LiTwo_nhds_zero.comp hinner

end DilogReflection
