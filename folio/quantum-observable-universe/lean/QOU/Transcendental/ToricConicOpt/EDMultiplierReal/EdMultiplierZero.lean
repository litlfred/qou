import QOU.Transcendental.ToricConicOpt.EDMultiplierReal.KernelGtOneOfNear

/-!
# `EDMultiplierReal`, step 12 of 18: `edMultiplier_zero`

Split from `QOU.Transcendental.ToricConicOpt.EDMultiplierReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EDMultiplierReal.lean`.

Archimedean step: T1 edMultiplier_zero
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.Optimization.EDMultiplier
open Real Filter Topology Matrix
open EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-! ### The multiplier and the dual cells along the ray of `μ★` -/

variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- Peak-normalised multiplier: `μ(γ) = p_n(γ) • μ★`. -/
noncomputable def peakMultiplier (μs : Fin m → ℝ) (n : ℕ) (γ : ℝ) : Fin m → ℝ :=
  overlap n γ • μs

/-- Kernel-normalised multiplier: `μ(γ) = K_n(γ) • μ★`. -/
noncomputable def edMultiplier (μs : Fin m → ℝ) (n : ℕ) (γ : ℝ) : Fin m → ℝ :=
  kernel n γ • μs

theorem edMultiplier_zero (μs : Fin m → ℝ) (n : ℕ) :
    edMultiplier μs n 0 = ((n : ℝ) + 1) • μs := by
  simp [edMultiplier, kernel_zero]

end QOU.Optimization.EDMultiplier
