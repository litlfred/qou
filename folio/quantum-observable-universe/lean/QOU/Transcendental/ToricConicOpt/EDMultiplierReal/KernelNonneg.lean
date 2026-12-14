import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.OverlapLtOne

/-!
# `EDMultiplierReal`, step 5 of 18: `kernel_nonneg`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T3 kernel_nonneg
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-- Reproducing kernel of the spin-`n/2` coherent states for the normalised
round measure: `K_n(γ) = (n+1) cos^{2n}(γ/2)`. -/
noncomputable def kernel (n : ℕ) (γ : ℝ) : ℝ := ((n : ℝ) + 1) * overlap n γ

theorem kernel_nonneg (n : ℕ) (γ : ℝ) : 0 ≤ kernel n γ :=
  mul_nonneg (by positivity) (overlap_nonneg n γ)

end QOU.Optimization.EDMultiplier
