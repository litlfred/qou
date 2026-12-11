import QOU.Transcendental.MassTheory.MobiusRegulator.RegulatorDifference

/-!
# `MobiusRegulator`, step 5 of 7: `bfhw_sub_ms_tendsto`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MobiusRegulator.lean`.

Archimedean step: T2 bfhw_sub_ms_tendsto
-/

open Filter Topology intervalIntegral
namespace QOU.MobiusRegulator

/-! ## Corollaries: the BFHW "4" and the freedom to move it -/

/-- The BFHW regulator: the arc-distance integral of eq. (3). -/
noncomputable def bfhwRegulator (ε l : ℝ) : ℝ :=
  ∫ _u in (0 : ℝ)..l, 2 * ∫ v in ε..l / 2, (v ^ 2)⁻¹

/-- The bare pole subtraction ("minimal subtraction"): `2l/ε`. -/
noncomputable def msRegulator (ε l : ℝ) : ℝ := 2 * l / ε

/-- For `l > 0`, `R_BFHW(ε,l) − R_ms(ε,l) → −4` as `ε → 0⁺` (it equals `−4`
for every `ε > 0`, by (a)). -/
theorem bfhw_sub_ms_tendsto (l : ℝ) (hl : 0 < l) :
    Tendsto (fun ε => bfhwRegulator ε l - msRegulator ε l) (𝓝[>] 0) (𝓝 (-4)) := by
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with ε (hε : 0 < ε)
  unfold bfhwRegulator msRegulator
  rw [bfhw_regularization_integral l ε hl hε]
  ring

end QOU.MobiusRegulator
