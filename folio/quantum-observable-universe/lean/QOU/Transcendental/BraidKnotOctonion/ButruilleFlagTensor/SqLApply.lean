import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffTcL

/-!
# The invariant tensors of the flag manifold, step 16 of 31: `sqL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.sqL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- The Hermitian square of a real linear map. -/
noncomputable def sqL (φ : E6 →L[ℝ] ℂ) : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  (Complex.reCLM ∘L φ).smulRight (Complex.reCLM ∘L φ) +
    (Complex.imCLM ∘L φ).smulRight (Complex.imCLM ∘L φ)

theorem sqL_apply (φ : E6 →L[ℝ] ℂ) (v w : E6) : sqL φ v w = (φ v * star (φ w)).re := by
  rw [Complex.mul_re]
  change (φ v).re * (φ w).re + (φ v).im * (φ w).im = (φ v).re * (φ w).re - (φ v).im * -(φ w).im
  ring

end QOU.Eightfold.ButruilleNK.Flag
