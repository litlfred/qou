import QOU.Transcendental.MassTheory.ConvolutionFlowFibre.HalfTwistUnit

/-!
# `ConvolutionFlowFibre`, step 5 of 7: `alt_eigen_arg`

Split from `QOU.Transcendental.MassTheory.ConvolutionFlowFibre` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConvolutionFlowFibre.lean`.

Archimedean step: T3 alt_eigen_arg
-/

namespace QOU.MassTheory.ConvolutionFlowFibre

open Complex Real

/-- **The Alt eigenvalue has phase `π`** for `q > 0`. -/
theorem alt_eigen_arg (q : ℝ) (hq : 0 < q) : arg (-(q : ℂ)⁻¹) = π := by
  have : (-(q : ℂ)⁻¹) = ((-q⁻¹ : ℝ) : ℂ) := by push_cast; ring
  rw [this, arg_ofReal_of_neg (by simpa using inv_pos.2 hq)]

end QOU.MassTheory.ConvolutionFlowFibre
