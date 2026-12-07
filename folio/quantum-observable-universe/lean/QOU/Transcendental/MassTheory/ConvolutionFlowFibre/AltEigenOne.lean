import QOU.Transcendental.MassTheory.ConvolutionFlowFibre.AltEigenArg

/-!
# `ConvolutionFlowFibre`, step 6 of 7: `altEigen_one`

Split from `QOU.Transcendental.MassTheory.ConvolutionFlowFibre` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConvolutionFlowFibre.lean`.

Archimedean step: T3 altEigen_one
-/

namespace QOU.MassTheory.ConvolutionFlowFibre

open Complex Real

/-- The Alt-channel flow `q^{−t} e^{iπt}`. -/
noncomputable def altEigen (q t : ℝ) : ℂ := ((q ^ (-t) : ℝ) : ℂ) * exp (↑(π * t) * I)

/-- **At `t = 1` the flow is the Alt eigenvalue `−q⁻¹`.** -/
theorem altEigen_one (q : ℝ) (hq : 0 < q) : altEigen q 1 = -(q : ℂ)⁻¹ := by
  unfold altEigen
  rw [Real.rpow_neg hq.le, Real.rpow_one, mul_one, exp_pi_mul_I]
  push_cast; ring

end QOU.MassTheory.ConvolutionFlowFibre
