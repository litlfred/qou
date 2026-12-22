import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit

/-!
# `FormBVersusCSTowerClassicalLimit`, step 1 of 13: `csShift_tendsto_zero`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 csShift_tendsto_zero
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- The CS shift tends to `0` as `q → 1`. -/
theorem csShift_tendsto_zero : Tendsto csShift (𝓝 1) (𝓝 0) := by
  have hc : ContinuousAt csShift 1 := by
    unfold csShift
    have hinv : ContinuousAt (fun q : ℝ => q⁻¹) 1 :=
      continuousAt_inv₀ one_ne_zero
    fun_prop (disch := exact one_ne_zero)
  simpa [csShift_one] using hc.tendsto

end
end QOU.AlphaEM.ClassicalLimit
